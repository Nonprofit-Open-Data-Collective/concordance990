#' Read the component tables
#'
#' @param src_dir Directory holding the component CSVs (default: the
#'   package's `extdata/src`).
#' @return A named list of data.tables.
#' @export
read_src <- function(src_dir = src_path()) {
  files <- c("forms", "parts", "tables", "variables", "xpaths", "xpath_overrides", "families", "xpath_forms")
  s <- lapply(files, function(f) read_cc_csv(file.path(src_dir, paste0(f, ".csv"))))
  names(s) <- files
  s$xpaths[, v1_order := as.integer(v1_order)]
  s
}

#' Build the unified concordance from the component tables
#'
#' @description
#' Joins xpaths to their variables, applies the xpath-level overrides, adds
#' table cardinality, and returns one row per xpath in v1 order.
#'
#' * `format = "v1"` returns the v1 layout: [concordance_columns] (the v1
#'   columns with the version fields of fix 24). For the baseline tables,
#'   which still have the v1 columns, it returns exactly [v1_columns] and
#'   reproduces the v1 file byte for byte (see [write_concordance()]).
#' * `format = "v2"` adds `family_id` and `part_id` after the v1 columns.
#'
#' @param src_dir Directory of component tables, or a list of component
#'   tables as returned by [read_src()].
#' @param format `"v1"` or `"v2"`.
#' @param form `NULL` (every xpath, each with its primary mapping), `"F990"`
#'   (990 and 990-EZ returns with their schedules), or a database parsed
#'   separately: `"F990PF"` (the 990-PF xpaths, the shared return header and
#'   Schedule B) or `"F990T"` (the 990-T, its Schedule A and the forms filed
#'   with it, and the shared return header). For a separate database the
#'   form-specific mappings in `xpath_forms.csv` are applied (an attachment
#'   such as CompensationExplanation maps to a 990 variable in 990 returns and
#'   to a PF variable in 990-PF returns).
#' @return A data.table.
#' @export
build_concordance <- function(src_dir = src_path(), format = c("v1", "v2"), form = NULL) {
  format <- match.arg(format)
  s <- if (is.list(src_dir)) lapply(src_dir, data.table::copy) else read_src(src_dir)
  s$xpaths[, v1_order := as.integer(v1_order)]
  if (!is.null(form)) {
    fm <- if (is.null(s$xpath_forms)) s$xpaths[0, .(xpath, variable_name)] else s$xpath_forms[form_id == form, .(xpath, variable_name)]
    own <- separate_databases[[form]]
    keep <- if (is.null(own)) {
      !s$xpaths$form %in% unlist(separate_databases)              # the 990 / 990-EZ database
    } else {
      s$xpaths$form %in% own | grepl("^/Return/ReturnHeader/", s$xpaths$xpath) |
        (form == "F990PF" & s$xpaths$form == "SCHED-B") | s$xpaths$xpath %in% fm$xpath
    }
    s$xpaths <- s$xpaths[keep]
    s$xpaths[fm, on = "xpath", variable_name := i.variable_name]
    # xpath-level overrides describe the primary mapping
    s$xpath_overrides <- s$xpath_overrides[!xpath %in% fm$xpath]
  }

  v <- data.table::copy(s$variables)
  data.table::setnames(v, "table_id", "rdb_table")
  x <- merge(s$xpaths, v, by = "variable_name", all.x = TRUE, sort = FALSE)
  if (anyNA(x$rdb_table)) stop("xpaths reference unknown variables: ",
                               paste(utils::head(x[is.na(rdb_table), variable_name]), collapse = ", "))

  ov <- s$xpath_overrides
  for (f in unique(ov$field)) {
    o <- ov[field == f, .(xpath, value)]
    x[o, on = "xpath", (f) := i.value]
  }

  tb <- s$tables[, .(rdb_table = table_id, rdb_relationship = cardinality, part_id)]
  x <- merge(x, tb, by = "rdb_table", all.x = TRUE, sort = FALSE)
  if (anyNA(x$rdb_relationship)) stop("xpaths reference unknown tables.")

  data.table::setorder(x, v1_order)
  base <- if ("schema_versions" %in% names(x)) concordance_columns else v1_columns
  cols <- if (format == "v1") base else c(base, "family_id", "part_id", intersect("multi_value", names(x)))
  x[, cols, with = FALSE]
}

#' Write the unified concordance
#'
#' @param d Output of [build_concordance()].
#' @param path CSV path. The v1 layout is written with CRLF line endings, as
#'   the v1 file is.
#' @param xlsx Optional path for a spreadsheet copy (needs openxlsx).
#' @export
write_concordance <- function(d, path, xlsx = NULL) {
  write_cc_csv(d, path, eol = "\r\n")
  if (!is.null(xlsx)) {
    if (!requireNamespace("openxlsx", quietly = TRUE)) stop("Package 'openxlsx' is required for xlsx output.")
    wb <- openxlsx::createWorkbook()
    openxlsx::addWorksheet(wb, "concordance")
    openxlsx::writeData(wb, "concordance", as.data.frame(d), withFilter = TRUE)
    openxlsx::freezePane(wb, "concordance", firstRow = TRUE, firstCol = TRUE)
    openxlsx::setColWidths(wb, "concordance", cols = seq_along(d), widths = 18)
    openxlsx::saveWorkbook(wb, xlsx, overwrite = TRUE)
  }
  invisible(path)
}

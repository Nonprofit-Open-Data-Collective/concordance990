# Filing evidence and the combined xpath report for 990-T returns, TY2020-2025.
# Reads the ef2 990-T builds (C:/Users/jdlec/Documents/990T/<year>/EFILE990T<year>.duckdb,
# made with ef2::build_database_990t()) and writes:
#   evidence/990t/            per-year and combined evidence (as evidence/pf/)
#   xpath_reports/990T-XPATH-REPORT.csv   every observed xpath, all years combined
# Run from the repository root:
#   Rscript data-raw/990t/build-evidence-990t.R [years]

suppressMessages(devtools::load_all(quiet = TRUE))
library(data.table)

args <- commandArgs(trailingOnly = TRUE)
years <- if (length(args)) as.integer(args) else 2020:2025
t_root <- "C:/Users/jdlec/Documents/990T"
out_dir <- "evidence/990t"

db_paths <- vapply(2020:2025, function(y) file.path(t_root, y, sprintf("EFILE990T%d.duckdb", y)), "")
names(db_paths) <- 2020:2025
stopifnot(all(file.exists(db_paths[as.character(years)])))

# collisions are computed against the draft 990-T crosswalk when it exists,
# otherwise against the 990 concordance (which maps only the shared header)
draft <- "data-raw/990t/concordance-990t-draft.csv"
cc <- if (file.exists(draft)) fread(draft, colClasses = "character") else build_concordance(format = "v1")

unlink(file.path(out_dir, "by_year", years), recursive = TRUE)
build_evidence(years, out_dir = out_dir, concordance = cc, db_paths = db_paths,
               temp_dir = file.path(tempdir(), "duckdb_spill"), memory_limit = "16GB", overwrite = TRUE)
combine_evidence(out_dir)

# ---- combined xpath report: every observed xpath, all years ----
st <- read_xpath_stats(file.path(out_dir, "xpath_stats.csv"))
fl <- fread(file.path(out_dir, "filings.csv"))
n_all <- sum(fl$n_filings)
vals <- fread(file.path(out_dir, "xpath_values.csv"), encoding = "UTF-8")
top <- vals[, .(top_values = paste(head(substr(gsub("[[:space:]]+", " ", value), 1, 40), 3), collapse = " | ")), by = xpath]

x <- st[, .(node_type = node_type[1],
            count_filings = sum(n_filings), count_occurrences = sum(n_occurrences),
            pct_filings = round(100 * sum(n_filings) / n_all, 3),
            filings_repeat = sum(n_filings_repeat), max_per_filing = max(max_per_filing),
            years = paste(sort(unique(tax_year)), collapse = ";"),
            schema_versions = paste(sort(unique(schema_version)), collapse = ";"),
            p_num = round(stats::weighted.mean(p_num, n_occurrences, na.rm = TRUE), 3),
            p_bool = round(stats::weighted.mean(p_bool, n_occurrences, na.rm = TRUE), 3),
            p_date = round(stats::weighted.mean(p_date, n_occurrences, na.rm = TRUE), 3),
            n_distinct = max_na(n_distinct)),
        by = xpath]
x <- merge(x, top, by = "xpath", all.x = TRUE)
x[, root := fifelse(grepl("^/Return/ReturnHeader", xpath), "ReturnHeader",
                    vapply(strsplit(xpath, "/", fixed = TRUE), function(p) if (length(p) >= 4) p[4] else "", ""))]
cc_cols <- unique(cc[, .(xpath, variable_name, rdb_table)])
x <- merge(x, cc_cols, by = "xpath", all.x = TRUE)
x[, status := fcase(node_type == "parent", "container",
                    is.na(variable_name) | variable_name == "", "observed, not mapped",
                    default = "mapped")]
setcolorder(x, c("xpath", "status", "root", "node_type", "count_filings", "pct_filings",
                 "count_occurrences", "filings_repeat", "max_per_filing", "years"))
setorder(x, -count_filings, xpath)
dir.create("xpath_reports", showWarnings = FALSE)
fwrite(x, "xpath_reports/990T-XPATH-REPORT.csv")
message(sprintf("990-T xpath report: %d xpaths (%d terminal) from %s filings, TY%s",
                nrow(x), sum(x$node_type == "terminal"), format(n_all, big.mark = ","),
                paste(range(years), collapse = "-")))

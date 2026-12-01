# data-raw/990t/xsd-990t.R
# Walk the IRS Form 990-T e-file schemas (Return990T.xsd, 2020v1.0-2022v7.0, kept
# in the sibling repository 990-schemas) and record, for every element:
#   xpath, node (leaf or group), data_type_xsd, the IRS <Description> and
#   <LineNumber> annotations, max_occurs, and repeat_path: the deepest
#   repeating ancestor-or-self (maxOccurs > 1), which decides the table a leaf
#   belongs to.
# The walk follows the same rules as data-raw/xsd-types.R (element -> named or
# inline complexType -> sequence/choice/all/group/complexContent extension).
# Included files a version folder lacks are taken from the nearest version
# that has them (the 990-T packages ship without Shared/).
#
# Writes data-raw/990t/xsd-990t.csv, one row per (xpath, attribute set), with
# the schema versions that declare it.
#   Rscript data-raw/990t/xsd-990t.R [path/to/990-schemas/schemas]

suppressMessages({library(data.table); library(xml2)})

args <- commandArgs(trailingOnly = TRUE)
schema_root <- normalizePath(if (length(args)) args[1] else "../990-schemas/schemas", mustWork = TRUE)
out_path <- "data-raw/990t/xsd-990t.csv"

version_of <- function(path) {
  m <- regmatches(path, regexpr("20[0-9]{2}v[0-9]+[.-][0-9]+", path))
  if (!length(m)) return(NA_character_)
  sub("-", ".", m, fixed = TRUE)
}

year_dirs <- file.path(schema_root, as.character(2019:2023))
year_dirs <- year_dirs[dir.exists(year_dirs)]
roots <- unlist(lapply(file.path(schema_root, c("2020", "2021", "2022")), function(d)
  Sys.glob(file.path(d, "990T*", "*", "TEGE", "TEGE990T", "Return990T.xsd"))))
roots <- data.table(file = normalizePath(roots, winslash = "/"), version = vapply(roots, version_of, ""))[order(version)]
message(nrow(roots), " 990-T schema versions: ", paste(roots$version, collapse = ", "))

all_xsd <- normalizePath(unlist(lapply(year_dirs, list.files, pattern = "\\.xsd$", recursive = TRUE,
                                       full.names = TRUE)), winslash = "/")
vbase <- function(file) sub("(.*/20[0-9]{2}v[0-9]+[.][0-9]+)/TEGE/.*", "\\1", file)
fallback <- function(missing, base) {
  rel <- substring(missing, nchar(base) + 2)
  cand <- all_xsd[endsWith(all_xsd, paste0("/", rel))]
  if (!length(cand)) return(NA_character_)
  v <- vapply(cand, version_of, "")
  cand[order(abs(as.integer(substr(v, 1, 4)) - as.integer(substr(version_of(base), 1, 4))))][1]
}

xsd_ns <- c(xsd = "http://www.w3.org/2001/XMLSchema")
local <- function(x) sub("^.*:", "", x)

load_closure <- function(root) {
  base <- vbase(root); seen <- character(); docs <- list(); queue <- root
  borrowed <- character(); missing <- character()
  while (length(queue)) {
    f <- queue[1]; queue <- queue[-1]
    if (f %in% seen) next
    seen <- c(seen, f)
    if (!file.exists(f)) {
      g <- fallback(f, base)
      if (is.na(g)) { missing <- c(missing, f); next }
      borrowed <- c(borrowed, g); f <- g
    }
    d <- tryCatch(read_xml(f), error = function(e) NULL)
    if (is.null(d)) { missing <- c(missing, f); next }
    docs[[f]] <- d
    locs <- xml_attr(xml_find_all(d, "/xsd:schema/xsd:include | /xsd:schema/xsd:import", xsd_ns), "schemaLocation")
    locs <- locs[!is.na(locs)]
    if (length(locs)) queue <- c(queue, normalizePath(file.path(dirname(f), locs), winslash = "/", mustWork = FALSE))
  }
  idx <- function(kind) {
    nodes <- unlist(lapply(docs, function(d) xml_find_all(d, paste0("/xsd:schema/xsd:", kind), xsd_ns)), recursive = FALSE)
    if (!length(nodes)) return(list())
    nm <- vapply(nodes, xml_attr, "", attr = "name")
    keep <- !duplicated(nm)
    stats::setNames(nodes[keep], nm[keep])
  }
  list(element = idx("element"), complex = idx("complexType"), group = idx("group"),
       borrowed = unique(borrowed), missing = unique(missing))
}

# <Description> and <LineNumber> are in the IRS default namespace, so match by local name
doc_of <- function(el, tag) {
  x <- xml_find_first(el, sprintf("xsd:annotation/xsd:documentation/*[local-name()='%s']", tag), xsd_ns)
  if (inherits(x, "xml_missing")) {
    if (tag != "Description") return("")
    x <- xml_find_first(el, "xsd:annotation/xsd:documentation", xsd_ns)  # plain-text documentation
    if (inherits(x, "xml_missing") || length(xml_children(x))) return("")
  }
  gsub("[[:space:]]+", " ", trimws(xml_text(x)))
}

walk_root <- function(root) {
  ix <- load_closure(root)
  rows <- list()
  add <- function(...) rows[[length(rows) + 1L]] <<- list(...)

  content <- function(node, path, rep, depth) {
    for (ch in xml_children(node)) {
      tag <- xml_name(ch)
      if (tag %in% c("sequence", "choice", "all")) content(ch, path, rep, depth)
      else if (tag == "element") element(ch, path, rep, depth + 1)
      else if (tag == "group") {
        g <- ix$group[[local(xml_attr(ch, "ref"))]]
        if (!is.null(g)) content(g, path, rep, depth)
      } else if (tag == "complexContent") {
        ext <- xml_find_first(ch, "xsd:extension | xsd:restriction", xsd_ns)
        b <- ix$complex[[local(xml_attr(ext, "base"))]]
        if (xml_name(ext) == "extension" && !is.null(b)) content(b, path, rep, depth)
        content(ext, path, rep, depth)
      }
    }
  }
  simple_base <- function(ct) {
    sc <- xml_find_first(ct, "xsd:simpleContent/*", xsd_ns)
    if (inherits(sc, "xml_missing")) return(NA_character_)
    b <- local(xml_attr(sc, "base"))
    while (!is.null(ix$complex[[b]])) {
      nx <- xml_find_first(ix$complex[[b]], "xsd:simpleContent/*", xsd_ns)
      if (inherits(nx, "xml_missing")) break
      b <- local(xml_attr(nx, "base"))
    }
    b
  }
  element <- function(el, prefix, rep, depth) {
    if (depth > 60) stop("recursion too deep at ", prefix)
    mo <- xml_attr(el, "maxOccurs")                    # on the reference, if a ref
    ref <- xml_attr(el, "ref")
    if (!is.na(ref)) {
      tgt <- ix$element[[local(ref)]]; if (is.null(tgt)) return(invisible())
      if (is.na(mo)) mo <- xml_attr(tgt, "maxOccurs")
      el <- tgt
    }
    if (is.na(mo)) mo <- "1"
    path <- paste0(prefix, "/", xml_attr(el, "name"))
    if (mo != "1") rep <- path
    desc <- doc_of(el, "Description"); line <- doc_of(el, "LineNumber")
    ty <- xml_attr(el, "type")
    ct <- NULL; leaf_type <- NA_character_
    if (!is.na(ty)) {
      t <- local(ty)
      if (!is.null(ix$complex[[t]])) ct <- ix$complex[[t]] else leaf_type <- if (startsWith(ty, "xsd:")) ty else t
    } else {
      inl <- xml_find_first(el, "xsd:complexType", xsd_ns)
      if (!inherits(inl, "xml_missing")) ct <- inl
      else {
        st <- xml_find_first(el, "xsd:simpleType/xsd:restriction", xsd_ns)
        leaf_type <- if (inherits(st, "xml_missing")) "" else { b <- xml_attr(st, "base"); if (startsWith(b, "xsd:")) b else local(b) }
      }
    }
    if (!is.null(ct)) {
      sb <- simple_base(ct)
      if (!is.na(sb)) leaf_type <- sb
    }
    if (!is.na(leaf_type)) {
      add(xpath = path, node = "leaf", data_type_xsd = leaf_type, description = desc, line_number = line,
          max_occurs = mo, repeat_path = rep)
    } else {
      add(xpath = path, node = "group", data_type_xsd = "", description = desc, line_number = line,
          max_occurs = mo, repeat_path = rep)
      content(ct, path, rep, depth)
    }
  }
  element(ix$element[["Return"]], "", "", 0)
  list(rows = rbindlist(rows), borrowed = ix$borrowed, missing = ix$missing)
}

res <- vector("list", nrow(roots))
for (i in seq_len(nrow(roots))) {
  w <- walk_root(roots$file[i])
  res[[i]] <- w$rows[, version := roots$version[i]]
  message(sprintf("%-9s %6d elements (%d leaves)  %d files borrowed, %d missing%s", roots$version[i],
                  nrow(w$rows), sum(w$rows$node == "leaf"), length(w$borrowed), length(w$missing),
                  if (length(w$missing)) paste0(": ", paste(utils::head(basename(w$missing), 6), collapse = ", ")) else ""))
}
all <- rbindlist(res)
vkey <- function(v) sprintf("%s%03d%03d", substr(v, 1, 4), as.integer(sub(".*v([0-9]+)\\..*", "\\1", v)),
                            as.integer(sub(".*\\.", "", v)))
all[, vk := vkey(version)]
# one row per xpath: attributes from the latest version that declares it
agg <- all[order(xpath, -as.numeric(vk))][, .(
  node = node[1], data_type_xsd = data_type_xsd[1], description = description[1], line_number = line_number[1],
  max_occurs = max_occurs[1], repeat_path = repeat_path[1],
  versions = paste(rev(unique(version)), collapse = ";"), n_versions = uniqueN(version),
  latest_version = version[1]), by = xpath]
fwrite(agg[order(xpath)], out_path)
message(sprintf("\n%d versions, %d xpaths (%d leaves) -> %s", uniqueN(all$version), nrow(agg),
                sum(agg$node == "leaf"), out_path))

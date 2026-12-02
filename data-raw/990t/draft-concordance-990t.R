# data-raw/990t/draft-concordance-990t.R
# Draft the Form 990-T concordance crosswalk from the filing evidence
# (xpath_reports/990T-XPATH-REPORT.csv, data-raw/990t/build-evidence-990t.R) and
# the IRS 990-T schemas (data-raw/990t/xsd-990t.csv, data-raw/990t/xsd-990t.R).
#
# Scope: every terminal xpath observed in a 990-T filing, TY2020-2025.
# * Return header: the shared 990 header mappings (F9-P00-T00-HEADER,
#   F9-P02-T00-SIGNATURE), unchanged; 990-T returns use the same
#   ReturnHeader990x schema.
# * Form 990-T (IRS990T): prefix T9, parts from the IRS line numbers
#   (Part I-V; the heading items A-J are part 00).
# * Schedule A (IRS990TScheduleA): prefix TA, parts I-XII. The schedule repeats,
#   one per unrelated trade or business, so its tables are all MANY.
# * Other documents filed with the 990-T (Form 4562, 8949, 1120 Schedule D,
#   statements, ...): prefix TX, one part per document, numbered by how many
#   filings carry it (documents past part 98 share part 99).
# Each table holds the fields of one repeating group (the deepest repeating
# ancestor in the schema, or in the filings for xpaths no local schema declares).
# A table is ONE (T00) when nothing above its fields repeats, otherwise MANY
# (T01+).
#
# Variable names are mechanical: <prefix>_<part>_<element name in upper snake
# case>, with the parent group added where names would collide, and shortened
# to 32 characters by dropping vowels. They are a draft for review.
#
# Writes
#   data-raw/990t/concordance-990t-draft.csv    the crosswalk, concordance columns
#   data-raw/990t/concordance-990t-review.csv   the same rows with review fields
#   data-raw/990t/tables-990t-draft.csv         one row per table
# Run from the repository root:
#   Rscript data-raw/990t/draft-concordance-990t.R

suppressMessages(devtools::load_all(quiet = TRUE))
library(data.table)

rep <- fread("xpath_reports/990T-XPATH-REPORT.csv", colClasses = "character")
num <- c("count_filings", "pct_filings", "count_occurrences", "filings_repeat", "max_per_filing",
         "p_num", "p_bool", "p_date")
rep[, (num) := lapply(.SD, as.numeric), .SDcols = num]
xsd <- fread("data-raw/990t/xsd-990t.csv", colClasses = "character")
groups <- fread("evidence/990t/xpath_groups.csv", colClasses = "character")
cc990 <- build_concordance(format = "v1")

obs <- rep[node_type == "terminal"]
n_years <- max(as.integer(unlist(strsplit(obs$years, ";"))))

# ---- 1. shared return header ----------------------------------------------------------------
hdr <- cc990[xpath %in% obs[root == "ReturnHeader", xpath]]
hdr_unmapped <- obs[root == "ReturnHeader" & !xpath %in% hdr$xpath, xpath]

# ---- 2. ReturnData xpaths -------------------------------------------------------------------
d <- obs[root != "ReturnHeader", .(xpath, root, count_filings, pct_filings, filings_repeat, max_per_filing,
                                    years, schema_versions, p_num, p_bool, p_date)]
d <- merge(d, xsd[node == "leaf", .(xpath, data_type_xsd, description, line_number, repeat_path)],
           by = "xpath", all.x = TRUE)
d[, in_schema := !is.na(repeat_path)]
for (cl in c("data_type_xsd", "description", "line_number", "repeat_path")) d[is.na(get(cl)), (cl) := ""]

# repeat path for xpaths no local schema declares: the observed repeating group
ev_rep <- unique(groups[repeat_root != "", .(xpath, repeat_root)])[, .(repeat_root = repeat_root[which.max(nchar(repeat_root))]), by = xpath]
d[ev_rep, on = "xpath", ev_repeat := i.repeat_root]
d[!(in_schema), repeat_path := fifelse(is.na(ev_repeat), "", ev_repeat)]
# a document that repeats under ReturnData (Schedule A, Form 4562, ...) makes all its fields MANY
doc_repeats <- unique(c(xsd[max_occurs != "1" & lengths(strsplit(xpath, "/")) == 4, xpath],
                        ev_rep[lengths(strsplit(repeat_root, "/")) == 4, repeat_root]))
d[, doc := paste0("/Return/ReturnData/", root)]
d[repeat_path == "" & doc %in% doc_repeats, repeat_path := doc]
d[, ev_repeat := NULL]

# ---- 3. prefix and part ---------------------------------------------------------------------
roman <- c(I = 1, II = 2, III = 3, IV = 4, V = 5, VI = 6, VII = 7, VIII = 8, IX = 9, X = 10, XI = 11, XII = 12)
part_of <- function(line) {
  m <- regmatches(line, regexpr("Part [IVX]+", line))
  out <- rep(0L, length(line))
  has <- grepl("Part [IVX]+", line)
  out[has] <- as.integer(roman[sub("Part ", "", regmatches(line, regexpr("Part [IVX]+", line)))])
  out
}
d[, prefix := fcase(root == "IRS990T", "T9", root == "IRS990TScheduleA", "TA", default = "TX")]
d[prefix != "TX", part := part_of(line_number)]
# a field with no line number takes the part of the other fields of its repeating group
d[prefix != "TX", grp_part := { p <- part[part > 0]; if (length(p)) as.integer(names(which.max(table(p)))) else 0L },
  by = .(prefix, repeat_path)]
d[prefix != "TX" & part == 0 & repeat_path != "" & repeat_path != doc, part := grp_part]
d[, grp_part := NULL]
tx_docs <- d[prefix == "TX", .(n = max(count_filings)), by = root][order(-n, root)]
tx_docs[, part := pmin(seq_len(.N), 99L)]
d[tx_docs, on = "root", part := i.part]

# ---- 4. tables --------------------------------------------------------------------------------
part_titles <- list(
  T9 = c("HEADER", "UBTI", "TAX-COMPUTATION", "TAX-PAYMENTS", "STATEMENTS", "SUPPLEMENTAL-INFO"),
  TA = c("HEADER", "TRADE-BUSINESS-INCOME", "DEDUCTIONS", "COST-GOODS-SOLD", "RENT-INCOME",
         "DEBT-FINANCED-INCOME", "CONTROLLED-ORG-INCOME", "INVEST-INCOME-501C7-9-17", "EXPLOITED-ACTIVITY-INCOME",
         "ADVERTISING-INCOME", "COMPENSATION-OFFICERS", "SUPPLEMENTAL-INFO", "OTHER"))
tag_of <- function(x) {                       # element name -> short upper tag
  w <- regmatches(x, gregexpr("[A-Z]+(?![a-z])|[A-Z]?[a-z]+|[0-9]+", x, perl = TRUE))[[1]]
  w <- toupper(w[!w %in% c("Grp", "Group", "Detail", "Dtl")])
  paste(head(w, 4), collapse = "-")
}
d[, table_key := paste(prefix, part, repeat_path)]
tabs <- d[, .(n = max(count_filings), repeat_path = repeat_path[1], doc = doc[1], root = root[1]),
          by = .(prefix, part, table_key)]
tabs[, many := repeat_path != ""]
# per part: the ONE table is T00; MANY tables are numbered T01.. by filings
setorder(tabs, prefix, part, many, -n, repeat_path)
tabs[, tnum := if (any(!many)) c(0L, seq_len(.N - 1L)) else seq_len(.N), by = .(prefix, part)]
tabs[, title := fcase(
  prefix == "TX", gsub("^IRS", "F", toupper(gsub("([0-9a-z])([A-Z])", "\\1-\\2", root))),
  default = mapply(function(p, pt) { t <- part_titles[[p]]; if (pt + 1 <= length(t)) t[pt + 1] else "OTHER" }, prefix, part))]
tabs[, grp := ifelse(repeat_path == "" | repeat_path == doc, "", vapply(basename(repeat_path), tag_of, ""))]
# table name: part title, then the repeating group's words not already in the
# title, cut on a word boundary at 48 characters
name_of <- function(title, grp) {
  tw <- strsplit(title, "-", fixed = TRUE)[[1]]
  gw <- if (grp == "") character() else strsplit(grp, "-", fixed = TRUE)[[1]]
  w <- c(tw, setdiff(gw, tw))
  while (length(w) > 1 && nchar(paste(w, collapse = "-")) > 48) w <- w[-length(w)]
  substr(paste(w, collapse = "-"), 1, 48)
}
tabs[, rdb_table := sprintf("%s-P%02d-T%02d-%s", prefix, part, tnum, mapply(name_of, title, grp))]
tabs[, rdb_relationship := fifelse(many, "MANY", "ONE")]
d[tabs, on = "table_key", `:=`(rdb_table = i.rdb_table, rdb_relationship = i.rdb_relationship)]
# a MANY group nested inside a repeating document: ef2 keys its rows by the
# innermost index only (EF2-13), so rows from different schedules can share a TABLE_ID
# (fixed in ef2 by table_rows(), Nonprofit-Open-Data-Collective/ef2#33)
d[, nested_repeat := repeat_path != "" & repeat_path != doc & doc %in% doc_repeats]

# ---- 5. variable names ------------------------------------------------------------------------
snake <- function(x) {
  w <- regmatches(x, gregexpr("[A-Z]+(?![a-z])|[A-Z]?[a-z]+|[0-9]+", x, perl = TRUE))
  vapply(w, function(v) {
    v <- toupper(v)
    if (length(v) > 1 && v[length(v)] %in% c("AMT", "AMOUNT")) v <- v[-length(v)]
    if (length(v) > 1 && v[length(v)] %in% c("IND", "CD")) v[length(v)] <- if (v[length(v)] == "IND") "X" else "CD"
    paste(v, collapse = "_")
  }, "")
}
filler <- c("AND", "OR", "OF", "THE", "FOR", "TO", "IN", "ON", "WITH", "BY", "FROM", "A", "AN")
# Shorten <prefix>_<part>_<words> to `max` characters. The first and last words
# are kept whole as long as possible (the last word often tells fields apart:
# ..._DT, ..._CD, ..._X).
shorten <- function(nm, max = 32) {
  p <- strsplit(nm, "_", fixed = TRUE)[[1]]
  head2 <- p[1:2]; body <- p[-(1:2)]
  len <- function(b) nchar(paste(c(head2, b), collapse = "_"))
  if (len(body) <= max) return(nm)
  # 1. drop filler words (never the only or the last word)
  keep <- !(body %in% filler) | seq_along(body) == length(body)
  if (any(keep)) body <- body[keep]
  # 2. drop vowels after the first letter, longest inner words first
  inner <- if (length(body) > 2) 2:(length(body) - 1) else integer()
  for (i in c(inner[order(-nchar(body[inner]))], 1, length(body))) {
    if (len(body) <= max) break
    body[i] <- paste0(substr(body[i], 1, 1), gsub("[AEIOU]", "", substring(body[i], 2)))
  }
  # 3. cut the longest word to no less than 3 letters, inner words first
  while (len(body) > max && any(nchar(body) > 3)) {
    cand <- which(nchar(body) == max(nchar(body)))
    i <- if (any(cand %in% inner)) cand[cand %in% inner][1] else cand[1]
    body[i] <- substr(body[i], 1, nchar(body[i]) - 1)
  }
  # 4. drop inner words
  while (len(body) > max && length(body) > 2) body <- body[-2]
  sub("_+$", "", substr(paste(c(head2, body), collapse = "_"), 1, max))
}
initials <- function(x) vapply(regmatches(x, gregexpr("[A-Z]+(?![a-z])|[A-Z]?[a-z]+|[0-9]+", x, perl = TRUE)),
                               function(w) { w <- toupper(w); w <- w[!w %in% c(filler, "GRP", "GROUP", "DETAIL", "DTL")]
                                 paste(substr(w, 1, 1), collapse = "") }, "")
d[, elem := basename(xpath)]
d[, parent := basename(dirname(xpath))]
d[, base := sprintf("%s_%02d_%s", prefix, part, snake(elem))]
# where two xpaths would share a name, add the initials of the parent group
dup <- d[, .N, by = base][N > 1, base]
d[base %in% dup & parent != root, base := sprintf("%s_%02d_%s_%s", prefix, part, initials(parent), snake(elem))]
d[, variable_name := vapply(base, shorten, "")]
# names still shared: number the second and later ones (_2, _3, ...), shortening to make room
setorder(d, -count_filings, xpath)
taken <- character()
vn <- d$variable_name
for (i in seq_along(vn)) {
  if (vn[i] %in% taken) {
    k <- 2L
    repeat {
      cand <- paste0(shorten(d$base[i], 32 - nchar(k) - 1), "_", k)
      if (!cand %in% taken && !cand %in% vn[-i]) break
      k <- k + 1L
    }
    vn[i] <- cand
  }
  taken <- c(taken, vn[i])
}
d[, variable_name := vn]
stopifnot(!anyDuplicated(d$variable_name), all(nchar(d$variable_name) <= 32))

# ---- 6. labels, locations, types ------------------------------------------------------------
words <- function(x) {
  w <- regmatches(x, gregexpr("[A-Z]+(?![a-z])|[A-Z]?[a-z]+|[0-9]+", x, perl = TRUE))
  vapply(w, function(v) { s <- tolower(paste(v, collapse = " ")); paste0(toupper(substr(s, 1, 1)), substring(s, 2)) }, "")
}
d[, label := fifelse(description != "", description, words(elem))]
d[, desc_out := fifelse(description != "", description, paste0(words(elem), " (no local IRS schema declares this xpath)"))]
line_of <- function(line) {
  l <- sub("^Part [IVX]+,? ?", "", line)
  l <- sub("^Lines? ", "", l)
  m <- regmatches(l, regexpr("^[0-9]+[a-zA-Z]?", l))
  out <- rep("", length(line)); has <- grepl("^[0-9]+[a-zA-Z]?", l)
  out[has] <- m
  out
}
d[, line := line_of(line_number)]
d[, line_pad := fifelse(line == "", "", sprintf("%02d%s", as.integer(sub("[a-zA-Z]$", "", line)),
                                                 toupper(sub("^[0-9]+", "", line))))]
d[, form_type := fcase(prefix == "T9", "T9", prefix == "TA", "TA", default = "TX")]
d[, loc_form := fcase(prefix == "T9", "F990-T", prefix == "TA", "F990-T-SCHED-A", default = paste0("F990-T-", toupper(root)))]
d[, location_code := sprintf("%s-PART-%02d%s", loc_form, part, fifelse(line_pad == "", "", paste0("-LINE-", line_pad)))]
d[, location_code_xsd := trimws(sprintf("[%s] %s", elem, line_number))]
d[, form_part := sprintf("PART-%02d", part)]
d[, form_line_number := fifelse(line_pad == "", "", paste("Line", tolower(line_pad)))]
# data_type_simple: from the XSD type; for xpaths no local schema declares,
# from the IRS element-name suffix (Amt, Ind, Dt, EIN, Cd, Txt ...), and only
# then from the values filed. Values alone mislead: amounts that are mostly 0
# or 1 look like checkboxes, and EINs look like numbers.
simple <- function(type, leaf, p_num, p_bool, p_date) {
  t <- tolower(type)
  id_like <- "phone|ein|ssn|zip|country|state|idtype|name|txt|text"
  out <- fcase(grepl("checkbox|boolean", t), "checkbox",
               grepl("date|timestamp|year", t), "date",
               grepl("amount|integer|decimal|count|number|ratio|percent|rate|quantity", t) & !grepl(id_like, t), "numeric",
               t != "", "text", default = NA_character_)
  na <- is.na(out)
  out[na] <- fcase(grepl("(EIN|SSN|PhoneNum|RegistrationNum|ZIPCd|Cd|Code|Txt|Desc|Nm|Name)$", leaf[na]), "text",
                   grepl("Ind$", leaf[na]), "checkbox",
                   grepl("(Dt|Date)$", leaf[na]), "date",
                   grepl("(Amt|Amount|Cnt|Count|Pct|Rt|Qty|Num|Hrs)$", leaf[na]), "numeric",
                   default = NA_character_)
  na <- is.na(out)
  out[na] <- fcase(p_bool[na] >= 0.99, "checkbox", p_date[na] >= 0.99, "date",
                   p_num[na] >= 0.99, "numeric", default = "text")
  out
}
d[, data_type_simple := simple(data_type_xsd, basename(xpath), p_num, p_bool, p_date)]
vers <- function(s) { v <- sort(unique(unlist(strsplit(s, ";")))); v }
d[, earliest_version := vapply(schema_versions, function(s) substr(vers(s)[1], 1, 4), "")]
d[, latest_version := vapply(schema_versions, function(s) substr(tail(vers(s), 1), 1, 4), "")]
# current and % reporting are measured in the newest complete tax year (a year
# still being filed, under 85% of the year before, is skipped): an xpath is
# current when it is filed in that year or later, and pct_filers_reporting is
# the share of 990-T returns that carry it in its own latest year up to then
st <- fread("evidence/990t/xpath_stats.csv")[node_type == "terminal"]
fl <- fread("evidence/990t/filings.csv")
ref_year <- { p <- partial_year(fl); if (is.na(p)) max(fl$tax_year) else p - 1L }
den <- fl[, .(den = sum(n_filings)), by = tax_year]
by_year <- st[, .(n = sum(n_filings)), by = .(xpath, tax_year)]
last <- by_year[tax_year <= ref_year][order(-tax_year)][, .SD[1], by = xpath]
last[den, on = "tax_year", pct := 100 * n / i.den]
d[last, on = "xpath", pct_filings := i.pct]
d[!xpath %in% last$xpath, pct_filings := NA_real_]          # filed only after the reference year
d[, current_version := xpath %in% by_year[tax_year >= ref_year, xpath]]
message(sprintf("reference year TY%d: %d of %d xpaths current", ref_year, sum(d$current_version), nrow(d)))

cw <- d[, .(xpath, variable_name, rdb_relationship, rdb_table, label, description = desc_out,
            location_code_xsd, location_code_family = location_code, location_code,
            form = "F990T", form_type, form_part, form_line_number, variable_scope = "T",
            data_type_xsd, data_type_simple, required = "", schema_versions, earliest_version, latest_version,
            current_version = toupper(as.character(current_version)), pct_filers_reporting = format_percent(pct_filings),
            production_rule = "", validated = "")]
hdr_out <- copy(hdr)[, (names(hdr)) := lapply(.SD, as.character)]
out <- rbind(hdr_out, cw, fill = TRUE)[, concordance_columns, with = FALSE]
setorder(out, form, location_code, xpath)
write_cc_csv(out, "data-raw/990t/concordance-990t-draft.csv")

review <- d[, .(xpath, variable_name, rdb_table, rdb_relationship, label, root, prefix, part, line_number,
                data_type_xsd, data_type_simple, in_schema, repeat_path, nested_repeat,
                count_filings, pct_filings, filings_repeat, max_per_filing, years)]
setorder(review, rdb_table, -count_filings)
fwrite(review, "data-raw/990t/concordance-990t-review.csv")
tb_out <- d[, .(rdb_relationship = rdb_relationship[1], n_variables = .N, max_filings = max(count_filings),
                repeat_path = repeat_path[1], nested_repeat = any(nested_repeat)), by = rdb_table][order(rdb_table)]
fwrite(tb_out, "data-raw/990t/tables-990t-draft.csv")

message(sprintf("990-T crosswalk draft: %d rows (%d shared header, %d 990-T), %d variables, %d tables (%d ONE, %d MANY)",
                nrow(out), nrow(hdr_out), nrow(cw), uniqueN(cw$variable_name), nrow(tb_out),
                sum(tb_out$rdb_relationship == "ONE"), sum(tb_out$rdb_relationship == "MANY")))
message(sprintf("  by prefix: %s", paste(capture.output(print(d[, .(xpaths = .N, tables = uniqueN(rdb_table)), by = prefix])), collapse = "\n")))
message(sprintf("  not in a local schema: %d xpaths; nested repeats (EF2-13): %d tables; header xpaths without a 990 mapping: %d",
                sum(!d$in_schema), uniqueN(d[nested_repeat == TRUE, rdb_table]), length(hdr_unmapped)))

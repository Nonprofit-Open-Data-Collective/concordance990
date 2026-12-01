# data-raw/990t/check-concordance-990t.R
# Check the draft 990-T crosswalk (data-raw/990t/concordance-990t-draft.csv):
#   1. structure: the concordance990 naming and table rules (R04-R07, R13)
#   2. cardinality against the filings: a ONE table's fields never repeat in a
#      filing; a MANY table's rows are keyed by a TABLE_ID that does
#   3. a trial build: relabel a copy of one ef2 990-T archive with the draft,
#      build every table with ef2::extract_tables_990t(), and count the cells
#      the pivot would drop (EF2-13: more than one value per OBJECTID,
#      TABLE_ID and variable)
# Writes data-raw/990t/check-990t.csv (one row per problem).
#   Rscript data-raw/990t/check-concordance-990t.R [year]

suppressMessages(devtools::load_all(quiet = TRUE))
library(data.table)

args <- commandArgs(trailingOnly = TRUE)
year <- if (length(args)) args[1] else "2023"
t_root <- "C:/Users/jdlec/Documents/990T"

cw <- fread("data-raw/990t/concordance-990t-draft.csv", colClasses = "character")
rv <- fread("data-raw/990t/concordance-990t-review.csv", colClasses = "character")
probs <- list()
add <- function(check, key, detail) if (length(key)) probs[[length(probs) + 1]] <<- data.table(check = check, item = key, detail = detail)

# ---- 1. structure ----
t <- cw[form == "F990T"]
bad <- t[!grepl("^[A-Z0-9]{2}_[0-9]{2}_[A-Z0-9_]+$", variable_name)]; add("R04 name pattern", bad$variable_name, bad$xpath)
bad <- t[nchar(variable_name) > 32]; add("R05 name length", bad$variable_name, bad$xpath)
pfx <- paste0(substr(t$rdb_table, 1, 2), "_", substr(t$rdb_table, 5, 6))
bad <- t[substr(variable_name, 1, 5) != pfx]; add("R06 prefix vs table", bad$variable_name, bad$rdb_table)
multi <- cw[, .(n = uniqueN(rdb_table)), by = variable_name][n > 1]; add("R07 one table per variable", multi$variable_name, "")
bad <- unique(t[grepl("-T00-", rdb_table) != (rdb_relationship == "ONE"), .(rdb_table, rdb_relationship)])
add("R13 T00 <-> ONE", bad$rdb_table, bad$rdb_relationship)
add("unique xpath", cw[duplicated(xpath), xpath], "")
bad <- t[!data_type_simple %in% c("numeric", "text", "checkbox", "date")]; add("R09 data type", bad$variable_name, bad$data_type_simple)

# ---- 2. cardinality against the filings ----
rv[, filings_repeat := as.numeric(filings_repeat)]
bad <- rv[rdb_relationship == "ONE" & filings_repeat > 0]
add("ONE table field repeats in filings", bad$variable_name, paste(bad$rdb_table, bad$filings_repeat, "filings"))

# ---- 3. trial build on a relabelled copy ----
src <- file.path(t_root, year, sprintf("EFILE990T%s.duckdb", year))
wd <- file.path(tempdir(), "check990t"); unlink(wd, recursive = TRUE)
dir.create(file.path(wd, year), recursive = TRUE); dir.create(file.path(wd, "CSV"))
db <- file.path(wd, year, basename(src)); file.copy(src, db)
con <- DBI::dbConnect(duckdb::duckdb(), dbdir = db)
duckdb::duckdb_register(con, "cw", as.data.frame(cw[, .(xpath, variable_name, rdb_table)]))
DBI::dbExecute(con, "UPDATE FLATXML f SET VARIABLE_NAME = cw.variable_name, RDB_TABLE = cw.rdb_table
                     FROM cw WHERE f.XPATH2 = cw.xpath")
lost <- as.data.table(DBI::dbGetQuery(con, "
  SELECT RDB_TABLE, VARIABLE_NAME, count(*) AS keys, sum(n - 1) AS cells_lost FROM (
    SELECT RDB_TABLE, VARIABLE_NAME, OBJECTID,
           CASE WHEN RDB_TABLE LIKE '%-T00-%' THEN 'T00' ELSE TABLE_ID END AS tid, count(*) AS n
    FROM FLATXML WHERE TYPE = 'terminal' AND RDB_TABLE <> ''
    GROUP BY ALL HAVING count(*) > 1) GROUP BY ALL ORDER BY cells_lost DESC"))
unmapped <- DBI::dbGetQuery(con, "SELECT count(*) n FROM FLATXML WHERE TYPE = 'terminal' AND RDB_TABLE = ''")$n
cells <- DBI::dbGetQuery(con, "SELECT count(*) n FROM FLATXML WHERE TYPE = 'terminal'")$n
DBI::dbDisconnect(con, shutdown = TRUE)
add("pivot drops cells (EF2-13)", lost$VARIABLE_NAME, sprintf("%s: %s cells in %s keys", lost$RDB_TABLE, lost$cells_lost, lost$keys))

old <- setwd(wd)
res <- tryCatch({
  suppressWarnings(suppressMessages(ef2::extract_tables_990t(wd = ".", years = year, ccf = cw)))
  "ok"
}, error = function(e) conditionMessage(e))
built <- list.files("CSV")
setwd(old)
n_tab <- uniqueN(cw$rdb_table)

out <- if (length(probs)) rbindlist(probs) else data.table(check = character(), item = character(), detail = character())
fwrite(out, "data-raw/990t/check-990t.csv")
message(sprintf("TY%s trial build: %s; %d of %d tables written; %s of %s terminal cells unmapped (%.2f%%)",
                year, res, length(built), n_tab, format(unmapped, big.mark = ","), format(cells, big.mark = ","),
                100 * unmapped / cells))
print(out[, .N, by = check])
if (nrow(lost)) { message("cells the pivot would drop, by table:"); print(lost[, .(cells_lost = sum(cells_lost)), by = RDB_TABLE][order(-cells_lost)][1:min(.N, 15)]) }

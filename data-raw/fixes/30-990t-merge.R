# Fix 30: merge the Form 990-T crosswalk into the component tables.
#
# Source: data-raw/990t/concordance-990t-draft.csv, drafted by
# data-raw/990t/draft-concordance-990t.R from the IRS 990-T schemas and the
# ef2 990-T builds (TY2020-2025, 116,872 returns). Its return-header rows are
# already in the 990 concordance and are not imported. The rest becomes a third
# database, parsed separately like the 990-PF, in three forms:
#   F990T          Form 990-T (prefix T9)
#   F990T-SCHED-A  Schedule A, one per unrelated trade or business (TA)
#   F990T-ATTACH   forms filed with the 990-T: 4562, 8949, 3800, ... (TX)
# Variable names are the draft's mechanical names (data-raw/990t/README.md).
#   Rscript data-raw/fixes/30-990t-merge.R

source("data-raw/fixes/_helpers.R")

dr <- read_cc_csv("data-raw/990t/concordance-990t-draft.csv")
s0 <- read_src()
dr <- dr[form == "F990T"]                       # the 990-T rows; the header rows are shared
stopifnot(!any(dr$xpath %in% s0$xpaths$xpath), !any(dr$variable_name %in% s0$variables$variable_name))
dr[, form := fcase(startsWith(rdb_table, "T9-"), "F990T", startsWith(rdb_table, "TA-"), "F990T-SCHED-A",
                   default = "F990T-ATTACH")]

# split exactly as v1 and the 990-PF were split (variable values from the most
# common xpath value, differences kept as xpath overrides)
v1 <- copy(dr)[, `:=`(versions = schema_versions, duplicated = "")][, v1_columns, with = FALSE]
tmp <- tempfile(fileext = ".csv"); write_cc_csv(v1, tmp)
p <- split_v1(tmp)

# xpaths in the current layout (version fields of fix 24), in crosswalk order
start <- max(as.integer(s0$xpaths$v1_order))
p$xpaths <- dr[, names(s0$xpaths)[names(s0$xpaths) != "v1_order"], with = FALSE][
  , v1_order := as.character(start + seq_len(.N))][, names(s0$xpaths), with = FALSE]

form_titles_990t <- c(
  "F990T" = "Form 990-T: Exempt Organization Business Income Tax Return",
  "F990T-SCHED-A" = "Form 990-T Schedule A: Unrelated Business Taxable Income From an Unrelated Trade or Business",
  "F990T-ATTACH" = "Forms Filed With the 990-T: Depreciation, Capital Gains, Credits and Minimum Tax")
p$forms[, title := form_titles_990t[form_id]]
p$forms <- p$forms[order(match(form_id, names(form_titles_990t)))]
p$forms[, sort_order := as.character(max(as.integer(s0$forms$sort_order)) + seq_len(.N))]

t9_parts <- c("00" = "Heading (items A-J)",
              "01" = "Part I - Total Unrelated Business Taxable Income",
              "02" = "Part II - Tax Computation",
              "03" = "Part III - Tax and Payments",
              "04" = "Part IV - Statements Regarding Certain Activities and Other Information",
              "05" = "Part V - Supplemental Information")
ta_parts <- c("00" = "Heading (items A-D)",
              "01" = "Part I - Unrelated Trade or Business Income",
              "02" = "Part II - Deductions Not Taken Elsewhere",
              "03" = "Part III - Cost of Goods Sold",
              "04" = "Part IV - Rent Income (From Real Property and Personal Property Leased With Real Property)",
              "05" = "Part V - Unrelated Debt-Financed Income",
              "06" = "Part VI - Interest, Annuities, Royalties, and Rents From Controlled Organizations",
              "07" = "Part VII - Investment Income of a Section 501(c)(7), (9), or (17) Organization",
              "08" = "Part VIII - Exploited Exempt Activity Income, Other Than Advertising Income",
              "09" = "Part IX - Advertising Income",
              "10" = "Part X - Compensation of Officers, Directors, and Trustees",
              "11" = "Part XI - Supplemental Information")
tx_forms <- c(IRS4562 = "Form 4562 - Depreciation and Amortization",
              IRS1120ScheduleD = "Form 1120 Schedule D - Capital Gains and Losses (corporations)",
              IRS8949 = "Form 8949 - Sales and Other Dispositions of Capital Assets",
              IRS1041ScheduleD = "Form 1041 Schedule D - Capital Gains and Losses (trusts)",
              IRS3800 = "Form 3800 - General Business Credit",
              IRS1041ScheduleI = "Form 1041 Schedule I - Alternative Minimum Tax (trusts)",
              IRS4626 = "Form 4626 - Alternative Minimum Tax (corporations)",
              IRS4136 = "Form 4136 - Credit for Federal Tax Paid on Fuels",
              IRS8801 = "Form 8801 - Credit for Prior Year Minimum Tax (individuals, estates and trusts)",
              IRS8827 = "Form 8827 - Credit for Prior Year Minimum Tax (corporations)",
              IRS2439 = "Form 2439 - Notice to Shareholder of Undistributed Long-Term Capital Gains")
root_of <- function(x) vapply(strsplit(x, "/", fixed = TRUE), `[`, "", 4)
tx_root <- unique(dr[form == "F990T-ATTACH", .(part_id = substr(rdb_table, 1, 6), root = root_of(xpath))])
stopifnot(!anyDuplicated(tx_root$part_id), all(tx_root$root %in% names(tx_forms)))
p$parts[, title := fcase(form_id == "F990T", t9_parts[part], form_id == "F990T-SCHED-A", ta_parts[part],
                         default = tx_forms[tx_root$root[match(part_id, tx_root$part_id)]])]
stopifnot(!anyNA(p$parts$title))
p$parts <- p$parts[order(match(form_id, names(form_titles_990t)), part_id)]
p$parts[, sort_order := as.character(max(as.integer(s0$parts$sort_order)) + seq_len(.N))]
p$tables <- p$tables[order(match(form_id, names(form_titles_990t)), table_id)]
p$tables[, sort_order := as.character(max(as.integer(s0$tables$sort_order)) + seq_len(.N))]
stopifnot(!any(p$tables$table_id %in% s0$tables$table_id), !any(p$parts$part_id %in% s0$parts$part_id))

fix_step(function(s) {
  for (tb in c("forms", "parts", "tables", "variables", "xpaths", "xpath_overrides")) {
    add <- copy(p[[tb]])
    for (cl in setdiff(names(s[[tb]]), names(add))) add[, (cl) := ""]
    s[[tb]] <- rbind(s[[tb]], add[, names(s[[tb]]), with = FALSE])
  }
  s
}, reason = "Merge the Form 990-T crosswalk (data-raw/990t/concordance-990t-draft.csv) as a third database: Form 990-T (F990T, T9), its Schedule A (F990T-SCHED-A, TA, one row per trade or business) and the forms filed with it (F990T-ATTACH, TX), split like v1. Labels are the IRS schema descriptions; variable names are mechanical and still to be reviewed. The shared return header keeps its 990 mappings.",
   evidence = "data-raw/990t/README.md; xpath_reports/990T-XPATH-REPORT.csv; ef2 990-T builds TY2020-2025 (116,872 returns)",
   type = "add", affects = TRUE)

# Form 990-T crosswalk (draft)

A first concordance for the Form 990-T (exempt organization business income tax
return), built from the filings and the IRS schemas. It is a draft for review
and is not yet part of the component tables in `inst/extdata/src/`.

## Sources

- **Filings.** ef2 990-T archives, TY2020-2025: 116,872 returns from the
  GTDC index of 2026-10-28, built with `ef2::build_database_990t()` into
  `C:/Users/jdlec/Documents/990T/<year>/EFILE990T<year>.duckdb`.
- **Schemas.** The IRS 990-T schemas 2020v1.0-2022v7.0 in the sibling repository
  `990-schemas`. No local copy exists for 2023 or later.

## Scripts, in run order

| Script | Writes |
|---|---|
| `xsd-990t.R` | `xsd-990t.csv`: every schema element, with its IRS description, line number, type and repeating group |
| `build-evidence-990t.R` | `evidence/990t/` and `xpath_reports/990T-XPATH-REPORT.csv` (all years combined) |
| `draft-concordance-990t.R` | `concordance-990t-draft.csv`, `concordance-990t-review.csv`, `tables-990t-draft.csv` |
| `check-concordance-990t.R` | `check-990t.csv`, plus a trial table build on a relabelled copy of one archive |

## Design

- **Return header.** The return header keeps the shared 990 mappings
  (`F9-P00-T00-HEADER`, `F9-P02-T00-SIGNATURE`), because the 990-T uses the same
  `ReturnHeader990x` schema.
- **Form 990-T.** Prefix `T9`, parts I-V from the IRS line numbers; the heading
  items A-J are part 00.
- **Schedule A.** Prefix `TA`, parts I-XI. Schedule A repeats, one per unrelated
  trade or business, so all its tables are MANY.
- **Other forms filed with the 990-T.** These are Forms 4562, 8949, 3800 and
  4136, the 1120 and 1041 Schedule D, and others. They get prefix `TX`, one
  part per form, numbered by how many filings carry it.
- **Tables.** A table holds the fields of one repeating group: ONE (`T00`) when
  nothing above the fields repeats, otherwise MANY (`T01`+).
- **Variable names.** Names are generated from the IRS element names:
  `<prefix>_<part>_<ELEMENT_NAME>`, with the parent group's initials where two
  fields would collide. Names are shortened to 32 characters.
- **Labels.** Labels and descriptions are the IRS schema descriptions. An xpath
  no local schema declares is labelled from its element name and marked so in
  `description`.

## Open items

- **Names need review.** The variable names are mechanical. Review the
  high-use T9 and TA names before merging into the component tables.
- **Groups that repeat inside a repeating form.** In 30 tables, a group repeats
  inside a form that itself repeats (e.g. Schedule A Part X officers, Form 4562
  property rows when a return has two 4562s). ef2 keyed those rows by the
  innermost index only (EF2-13, "Schedule K copies"), so in the TY2023 trial
  build about 1,200 cells would be dropped (`check-990t.csv`). The fix is in
  ef2, not in the crosswalk: Nonprofit-Open-Data-Collective/ef2#33 renumbers
  the merged rows and adds `PARENT_ID` to nested tables, and drops no cells in
  TY2021 or TY2023. `check-concordance-990t.R` still counts drops with the old
  keys.
- **Form 3800 and 2023+ schemas.** Form 3800 is 1,909 of the 2,863 xpaths. It
  was redesigned for 2023, and no local schema covers the new layout. Those
  fields, and other xpaths missing from the 2020-2022 schemas (1,799 in all),
  are labelled from their element names and typed from the values filed.
- **Merged as fix 30.** `data-raw/fixes/30-990t-merge.R` adds the crosswalk to
  `inst/extdata/src/` as a third database: `concordance(form = "F990T")`,
  `data_dictionary("F990T")`, `concordance-990t.csv`, the
  [990-T dictionary](../../vignettes/articles/data-dictionary-990t.Rmd) and a
  validation page per variable. To change a mapping now, write a new fix
  script; re-running this draft does not update the component tables.

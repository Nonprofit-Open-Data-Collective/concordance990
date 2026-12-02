# TA_06_BUSINESS_NAME_LINE_1_TXT

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TA_06_BUSINESS_NAME_LINE_1_TXT

Business name line 1

- Description: Business name line 1

- Table:

  [`TA-P06-T02-CONTROLLED-ORG-INCOME-INT-ANNTS-RYLTS-RENT`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#ta-p06-t02-controlled-org-income-int-annts-rylts-rent)
  (many)

- Part: Part VI - Interest, Annuities, Royalties, and Rents From
  Controlled Organizations

- Location:

  `F990-T-SCHED-A-PART-06`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TA

1 / 1

xpaths observed / mapped

1.3k

filings with a value

2020–2025

tax years observed

0

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values are text, not numbers | 0% of values are numeric |
| ✓ pass | No sign of truncation | longest values do not sit at a common field limit |

No flags.

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990TScheduleA/IntAnntsRyltsRentCtrlOrgGrp/BusinessName/BusinessNameLine1Txt` | TA | 2020–2025 | 1,326 | 1.07% | 17.3% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 260 | 276 | 270 | 267 | 221 | 32 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 1 | 1 | 1 | 1 | 1 | 1 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990-T  | 1,326   | 19             | 68      |

### Most common values

| Value   | Filings | Share |
|---------|---------|-------|
| (blank) | 57      | 28.6% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | BOSTON & MAINE RAILROAD HISTORICAL SOCI… |  | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202612519339300001_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TA_06_BUSINESS_NAME_LINE_1_TXT, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

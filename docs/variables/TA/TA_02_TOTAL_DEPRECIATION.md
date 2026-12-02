# TA_02_TOTAL_DEPRECIATION

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TA_02_TOTAL_DEPRECIATION

Depreciation

- Description: Depreciation

- Table:

  [`TA-P02-T01-DEDUCTIONS`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#ta-p02-t01-deductions)
  (many)

- Part: Part II - Deductions Not Taken Elsewhere

- Location:

  `F990-T-SCHED-A-PART-02-LINE-07`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TA

1 / 1

xpaths observed / mapped

20k

filings with a value

2020–2025

tax years observed

1

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values parse as numbers | 100.0% of values are numeric |
| ✓ pass | No sudden change in the median between adjacent years | largest change 2.6x (IRS990TScheduleA/TotalDepreciationAmt, 990T, TY2024) |
| ✓ pass | Pooled xpaths are on the same scale (same return type) | largest ratio of medians between xpaths: 1.0x |
| ⓘ info | Sign convention | 0.0% of values are negative (fine for net amounts) |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990TScheduleA/TotalDepreciationAmt` | many-to-one table, but 71% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990TScheduleA/TotalDepreciationAmt` | TA | 2020–2025 | 20,000 | 17.9% | 16.7% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 3.7k | 3.9k | 3.9k | 4.2k | 3.7k | 609 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 16 | 16 | 17 | 18 | 18 | 15 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25   | Median | P75    | P99     |
|--------|---------|-----------|--------|------------|-------|--------|--------|---------|
| 990-T  | 20,000  | 100.0%    | 26.8%  | 0.0%       | 1,546 | 6,109  | 27,583 | 456,151 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | IRVINE CANAAN CHRISTIAN COMMUNITY CHURCH | 173513 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202640699339300609_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TA_02_TOTAL_DEPRECIATION, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

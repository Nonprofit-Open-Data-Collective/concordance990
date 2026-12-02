# TX_06_SMLLR_ADJSTD_ALT_MIN_SCH_D

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_06_SMLLR_ADJSTD_ALT_MIN_SCH_D

Smaller Of Adjusted Alternative Minimum Tax Or Schedule D Amount

- Description: Smaller Of Adjusted Alternative Minimum Tax Or Schedule D
  Amount

- Table:

  [`TX-P06-T00-F1041-SCHEDULE-I`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p06-t00-f1041-schedule-i)
  (one)

- Part: Form 1041 Schedule I - Alternative Minimum Tax (trusts)

- Location:

  `F990-T-IRS1041SCHEDULEI-PART-06-LINE-65`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

598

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
| ✓ pass | Pooled xpaths are on the same scale (same return type) | largest ratio of medians between xpaths: 1.0x |
| ⓘ info | Sign convention | 0.2% of values are negative (fine for net amounts) |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `INCIDENCE_BREAK` | ▲ warn | (variable) | 990T fill rate changes up to 5.8x year-on-year (in 2025) | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS1041ScheduleI/SmllrOfAdjustedAltMinOrSchDAmt` | TX | 2020–2025 | 598 | 0.724% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 63 | 115 | 135 | 131 | 149 | 5 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | \<1 | \<1 | 1 | 1 | 1 | \<1 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25   | Median | P75     | P99       |
|--------|---------|-----------|--------|------------|-------|--------|---------|-----------|
| 990-T  | 598     | 100.0%    | 7.7%   | 0.2%       | 5,833 | 21,735 | 223,137 | 4,363,201 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | RUTH LLOYD TRUST FBO METROPOLITAN MUSEUM | 9837 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202621899339310757_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_06_SMLLR_ADJSTD_ALT_MIN_SCH_D, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

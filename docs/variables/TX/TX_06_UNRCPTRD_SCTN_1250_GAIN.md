# TX_06_UNRCPTRD_SCTN_1250_GAIN

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_06_UNRCPTRD_SCTN_1250_GAIN

Unrecaptured Section 1250 Gains Amount

- Description: Unrecaptured Section 1250 Gains Amount

- Table:

  [`TX-P06-T00-F1041-SCHEDULE-I`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p06-t00-f1041-schedule-i)
  (one)

- Part: Form 1041 Schedule I - Alternative Minimum Tax (trusts)

- Location:

  `F990-T-IRS1041SCHEDULEI-PART-06-LINE-57`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

33

filings with a value

2020–2024

tax years observed

0

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values parse as numbers | 100.0% of values are numeric |
| ⓘ info | Sign convention | 0.0% of values are negative (fine for net amounts) |

No flags.

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS1041ScheduleI/UnrecapturedSection1250GainAmt` | TX | 2020–2024 | 33 | 0.034% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 3 | 6 | 12 | 5 | 7 |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | \<1 | \<1 | \<1 | \<1 | \<1 |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25    | Median | P75     | P99     |
|--------|---------|-----------|--------|------------|--------|--------|---------|---------|
| 990-T  | 33      | 100.0%    | 9.1%   | 0.0%       | 22,888 | 94,006 | 115,269 | 138,406 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2024 | 990T | x1 | TRUSTEES OF THE ESTATE OF BERNICE PAUAHI | 213 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202611359339302496_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_06_UNRCPTRD_SCTN_1250_GAIN, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

# TX_09_NT_SCH_D_ADJ_NT_GN_TMS_PCT

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_09_NT_SCH_D_ADJ_NT_GN_TMS_PCT

Net Schedule D or Adjusted Net Gain Times Percentage Amount

- Description: Net Schedule D or Adjusted Net Gain Times Percentage
  Amount

- Table:

  [`TX-P09-T00-F8801`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p09-t00-f8801)
  (one)

- Part: Form 8801 - Credit for Prior Year Minimum Tax (individuals,
  estates and trusts)

- Location:

  `F990-T-IRS8801-PART-09-LINE-52`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

1

filings with a value

2022–2022

tax years observed

0

open flags

## Checks

### Value checks

| Result | Value check             | Detail                       |
|--------|-------------------------|------------------------------|
| ✓ pass | Values parse as numbers | 100.0% of values are numeric |

No flags.

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS8801/NetSchDOrAdjNetGainTimesPctAmt` | TX | 2022–2022 | 1 | 0.00442% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 |  |  | 1 |  |  |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T |  |  | \<1 |  |  |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25   | Median | P75   | P99   |
|--------|---------|-----------|--------|------------|-------|--------|-------|-------|
| 990-T  | 1       | 100.0%    | 0.0%   | 0.0%       | 1,027 | 1,027  | 1,027 | 1,027 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2022 | 990T | x1 | DEER CREEK FOUNDATION | 1027 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202313189339302911_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_09_NT_SCH_D_ADJ_NT_GN_TMS_PCT, report type *number*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

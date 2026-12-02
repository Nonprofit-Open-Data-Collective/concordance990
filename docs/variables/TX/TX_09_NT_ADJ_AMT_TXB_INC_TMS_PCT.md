# TX_09_NT_ADJ_AMT_TXB_INC_TMS_PCT

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_09_NT_ADJ_AMT_TXB_INC_TMS_PCT

Net Adjustment AMT Taxable Incorporated Times Percentage Amount

- Description: Net Adjustment AMT Taxable Incorporated Times Percentage
  Amount

- Table:

  [`TX-P09-T00-F8801`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p09-t00-f8801)
  (one)

- Part: Form 8801 - Credit for Prior Year Minimum Tax (individuals,
  estates and trusts)

- Location:

  `F990-T-IRS8801-PART-09-LINE-33`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

29

filings with a value

2020–2024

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
| x1 | `IRS8801/NetAdjAMTTxblIncTimesPctAmt` | TX | 2020–2024 | 29 | 0.0437% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 2 | 4 | 5 | 9 | 9 |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | \<1 | \<1 | \<1 | \<1 | \<1 |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25    | Median | P75    | P99    |
|--------|---------|-----------|--------|------------|--------|--------|--------|--------|
| 990-T  | 29      | 100.0%    | 13.8%  | 0.0%       | 30,853 | 30,853 | 30,853 | 46,945 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2024 | 990T | x1 | JOHN L SANTIKOS CHARITABLE FOUNDATION | 817334 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202533219339301848_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_09_NT_ADJ_AMT_TXB_INC_TMS_PCT, report type *number*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

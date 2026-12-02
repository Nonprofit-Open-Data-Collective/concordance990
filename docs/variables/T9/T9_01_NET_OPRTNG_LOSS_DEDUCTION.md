# T9_01_NET_OPRTNG_LOSS_DEDUCTION

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# T9_01_NET_OPRTNG_LOSS_DEDUCTION

Net operating loss deduction

- Description: Net operating loss deduction

- Table:

  [`T9-P01-T00-UBTI`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#t9-p01-t00-ubti)
  (one)

- Part: Part I - Total Unrelated Business Taxable Income

- Location:

  `F990-T-PART-01-LINE-06`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: T9

1 / 1

xpaths observed / mapped

40k

filings with a value

2020–2025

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
| x1 | `IRS990T/NetOperatingLossDeductionAmt` | T9 | 2020–2025 | 40,196 | 32.6% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 8.2k | 8.4k | 7.8k | 8.1k | 6.7k | 1.1k |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 36 | 35 | 34 | 35 | 33 | 27 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25 | Median | P75 | P99     |
|--------|---------|-----------|--------|------------|-----|--------|-----|---------|
| 990-T  | 40,196  | 100.0%    | 73.1%  | 0.0%       | 0   | 0      | 0   | 267,734 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | ROCHESTER CATHOLIC PRESS ASSOCIATION INC | 0 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202611289339300106_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
T9_01_NET_OPRTNG_LOSS_DEDUCTION, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

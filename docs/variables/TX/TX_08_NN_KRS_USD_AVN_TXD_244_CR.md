# TX_08_NN_KRS_USD_AVN_TXD_244_CR

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_08_NN_KRS_USD_AVN_TXD_244_CR

Nontaxable use taxed at \$.244 - Credit

- Description: Nontaxable use taxed at \$.244 - Credit

- Table:

  [`TX-P08-T00-F4136`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p08-t00-f4136)
  (one)

- Part: Form 4136 - Credit for Federal Tax Paid on Fuels

- Location:

  `F990-T-IRS4136-PART-08-LINE-05C`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

108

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
| x1 | `IRS4136/NonTxKrsnUsedInAvnTxd244CrAmt` | TX | 2020–2025 | 108 | 0.0971% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 15 | 22 | 23 | 27 | 20 | 1 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25   | Median | P75   | P99    |
|--------|---------|-----------|--------|------------|-------|--------|-------|--------|
| 990-T  | 108     | 100.0%    | 65.7%  | 0.0%       | 2,033 | 7,850  | 8,465 | 20,523 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | CRITICAL CARE SERVICES INC | 101374 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202612659339300406_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_08_NN_KRS_USD_AVN_TXD_244_CR, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

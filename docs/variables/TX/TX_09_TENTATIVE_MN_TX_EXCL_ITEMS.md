# TX_09_TENTATIVE_MN_TX_EXCL_ITEMS

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_09_TENTATIVE_MN_TX_EXCL_ITEMS

Tentative Minimum Tax On Exclusion Items Amount

- Description: Tentative Minimum Tax On Exclusion Items Amount

- Table:

  [`TX-P09-T00-F8801`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p09-t00-f8801)
  (one)

- Part: Form 8801 - Credit for Prior Year Minimum Tax (individuals,
  estates and trusts)

- Location:

  `F990-T-IRS8801-PART-09-LINE-13`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

98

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
| x1 | `IRS8801/TentativeMinTaxOnExclItemsAmt` | TX | 2020–2025 | 98 | 0.102% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 11 | 14 | 22 | 29 | 21 | 1 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25    | Median | P75     | P99     |
|--------|---------|-----------|--------|------------|--------|--------|---------|---------|
| 990-T  | 98      | 100.0%    | 3.1%   | 0.0%       | 10,899 | 32,359 | 256,487 | 763,137 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | HUMMEL FAMILY FOUNDATION | 377029 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202612459339300906_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_09_TENTATIVE_MN_TX_EXCL_ITEMS, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

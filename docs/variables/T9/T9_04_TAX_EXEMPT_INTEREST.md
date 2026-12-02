# T9_04_TAX_EXEMPT_INTEREST

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# T9_04_TAX_EXEMPT_INTEREST

Tax exempt interest received or accrued during the tax year

- Description: Tax exempt interest received or accrued during the tax
  year

- Table:

  [`T9-P04-T00-STATEMENTS`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#t9-p04-t00-statements)
  (one)

- Part: Part IV - Statements Regarding Certain Activities and Other
  Information

- Location:

  `F990-T-PART-04-LINE-03`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: T9

1 / 1

xpaths observed / mapped

19k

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
| ✓ pass | Pooled xpaths are on the same scale (same return type) | largest ratio of medians between xpaths: 1.0x |
| ⓘ info | Sign convention | 0.0% of values are negative (fine for net amounts) |

No flags.

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990T/TaxExemptInterestAmt` | T9 | 2020–2025 | 18,736 | 17.1% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 3.3k | 3.7k | 3.5k | 3.7k | 3.5k | 992 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 15 | 16 | 15 | 16 | 17 | 25 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25 | Median | P75 | P99     |
|--------|---------|-----------|--------|------------|-----|--------|-----|---------|
| 990-T  | 18,736  | 100.0%    | 90.1%  | 0.0%       | 0   | 0      | 0   | 132,438 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | SENIOR CITIZENS DOLLAR A MONTH CLUB | 0 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202601359339301665_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
T9_04_TAX_EXEMPT_INTEREST, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

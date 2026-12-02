# T9_03_FRGN_TX_PD_WTHHLD_AT_SRCE

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# T9_03_FRGN_TX_PD_WTHHLD_AT_SRCE

Tax paid or withheld at source - foreign

- Description: Tax paid or withheld at source - foreign

- Table:

  [`T9-P03-T00-TAX-PAYMENTS`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#t9-p03-t00-tax-payments)
  (one)

- Part: Part III - Tax and Payments

- Location:

  `F990-T-PART-03-LINE-06D`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: T9

1 / 1

xpaths observed / mapped

2.6k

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
| ⓘ info | Sign convention | 0.0% of values are negative (fine for net amounts) |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `INCIDENCE_BREAK` | ▲ warn | (variable) | 990T fill rate changes up to 10.0x year-on-year (in 2024) | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990T/ForeignTaxPdWithheldAtSrceAmt` | T9 | 2020–2025 | 2,621 | 8.54% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 144 | 189 | 177 | 197 | 1.8k | 155 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 1 | 1 | 1 | 1 | 9 | 4 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25 | Median | P75 | P99    |
|--------|---------|-----------|--------|------------|-----|--------|-----|--------|
| 990-T  | 2,621   | 100.0%    | 95.2%  | 0.0%       | 0   | 0      | 0   | 52,598 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | FUTURE FARMERS OF AMERICA | 0 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202622389339300207_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
T9_03_FRGN_TX_PD_WTHHLD_AT_SRCE, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

# TX_03_LTCGL_TTL_COST_OTHER_BASIS

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_03_LTCGL_TTL_COST_OTHER_BASIS

Total cost or other basis

- Description: Total cost or other basis

- Table:

  [`TX-P03-T01-F8949-LONG-TERM-CAPITAL-GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p03-t01-f8949-long-term-capital-gain)
  (many)

- Part: Form 8949 - Sales and Other Dispositions of Capital Assets

- Location:

  `F990-T-IRS8949-PART-03-LINE-02`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

2.2k

filings with a value

2020–2025

tax years observed

2

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values parse as numbers | 100.0% of values are numeric |
| ✓ pass | Pooled xpaths are on the same scale (same return type) | largest ratio of medians between xpaths: 1.0x |
| ⓘ info | Sign convention | 0.1% of values are negative (fine for net amounts) |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `INCIDENCE_BREAK` | ▲ warn | (variable) | 990T fill rate changes up to 5.9x year-on-year (in 2025) | open |
| `MANY_NOT_REPEATING` | ⓘ info | `IRS8949/LongTermCapitalGainAndLossGrp/TotalCostOrOtherBasisAmt` | many-to-one table, but 96% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS8949/LongTermCapitalGainAndLossGrp/TotalCostOrOtherBasisAmt` | TX | 2020–2025 | 2,180 | 2.19% | 2.8% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 406 | 411 | 404 | 494 | 450 | 15 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 2 | 2 | 2 | 2 | 2 | \<1 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25 | Median | P75    | P99       |
|--------|---------|-----------|--------|------------|-----|--------|--------|-----------|
| 990-T  | 2,180   | 100.0%    | 49.1%  | 0.1%       | 58  | 3,500  | 31,271 | 8,255,727 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | Young Mens Christian Association of the… | 0 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202631629339300208_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_03_LTCGL_TTL_COST_OTHER_BASIS, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

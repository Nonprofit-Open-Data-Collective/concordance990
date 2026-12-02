# TX_03_CGLA_SOLD_OR_DISPOSED_DT

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_03_CGLA_SOLD_OR_DISPOSED_DT

Date sold or disposed

- Description: Date sold or disposed

- Table:

  [`TX-P03-T02-F8949-CAPITAL-GAIN-AND-LOSS`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p03-t02-f8949-capital-gain-and-loss)
  (many)

- Part: Form 8949 - Sales and Other Dispositions of Capital Assets

- Location:

  `F990-T-IRS8949-PART-03-LINE-01`

- Type: date

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

901

filings with a value

2020–2025

tax years observed

1

open flags

## Checks

### Value checks

| Result | Value check     | Detail                       |
|--------|-----------------|------------------------------|
| ✓ pass | One date format | 100.0% use date (YYYY-MM-DD) |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS8949/LongTermCapitalGainAndLossGrp/CapitalGainAndLossAssetGrp/SoldOrDisposedDt` | many-to-one table, but 62% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS8949/LongTermCapitalGainAndLossGrp/CapitalGainAndLossAssetGrp/SoldOrDisposedDt` | TX | 2020–2025 | 901 | 0.806% | 33.1% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 191 | 188 | 155 | 187 | 166 | 14 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 1 | 1 | 1 | 1 | 1 | \<1 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Format       | Filings | Share  |
|--------------|---------|--------|
| `9999-99-99` | 901     | 100.0% |

Format of the values: `9` a digit, `A` a letter.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | JL WILLIAMS FOUNDATION INC | 2025-12-31 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202602089339300320_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_03_CGLA_SOLD_OR_DISPOSED_DT, report type *date*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

# TX_03_CGLA_DT_ACQRD_INHRTD_CD_2

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_03_CGLA_DT_ACQRD_INHRTD_CD_2

Date acquired text

- Description: Date acquired text

- Table:

  [`TX-P03-T04-F8949-CAPITAL-GAIN-AND-LOSS`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p03-t04-f8949-capital-gain-and-loss)
  (many)

- Part: Form 8949 - Sales and Other Dispositions of Capital Assets

- Location:

  `F990-T-IRS8949-PART-03-LINE-01`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

1.0k

filings with a value

2020–2025

tax years observed

2

open flags

## Checks

### Value checks

| Result | Value check            | Detail                                     |
|--------|------------------------|--------------------------------------------|
| ✓ pass | Small code list        | up to 1 distinct values per xpath and year |
| ✓ pass | Codes share one format | 100% have the shape AAAAAAA                |
| ✓ pass | Consistent letter case | 0.0% of values are lower case              |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `INCIDENCE_BREAK` | ▲ warn | (variable) | 990T fill rate changes up to 19.0x year-on-year (in 2025) | open |
| `MANY_NOT_REPEATING` | ⓘ info | `IRS8949/ShortTermCapitalGainAndLossGrp/CapitalGainAndLossAssetGrp/DateAcquiredInheritedCd` | many-to-one table, but 65% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS8949/ShortTermCapitalGainAndLossGrp/CapitalGainAndLossAssetGrp/DateAcquiredInheritedCd` | TX | 2020–2025 | 1,021 | 0.942% | 32.0% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 193 | 210 | 191 | 231 | 194 | 2 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 1 | 1 | 1 | 1 | 1 | \<1 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Value     | Filings | Share  |
|-----------|---------|--------|
| `VARIOUS` | 1,021   | 100.0% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | INTERNATIONAL ASSOC FOR AQUATIC ANIMAL … | VARIOUS | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202632159339300218_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_03_CGLA_DT_ACQRD_INHRTD_CD_2, report type *code*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

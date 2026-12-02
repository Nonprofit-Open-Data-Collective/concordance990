# T9_04_PRINCIPAL_BSNSS_ACTVTY_CD

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# T9_04_PRINCIPAL_BSNSS_ACTVTY_CD

Activity code

- Description: Activity code

- Table:

  [`T9-P04-T01-STATEMENTS-POST-2017-NOL-CARRYOVER`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#t9-p04-t01-statements-post-2017-nol-carryover)
  (many)

- Part: Part IV - Statements Regarding Certain Activities and Other
  Information

- Location:

  `F990-T-PART-04-LINE-05`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: T9

1 / 1

xpaths observed / mapped

37k

filings with a value

2021–2025

tax years observed

1

open flags

## Checks

### Value checks

| Result | Value check            | Detail                                       |
|--------|------------------------|----------------------------------------------|
| ▲ warn | Small code list        | up to 339 distinct values per xpath and year |
| ✓ pass | Codes share one format | 98% have the shape 999999                    |
| ✓ pass | Consistent letter case | 0.0% of values are lower case                |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990T/Post2017NOLCarryoverGrp/PrincipalBusinessActivityCd` | many-to-one table, but 84% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990T/Post2017NOLCarryoverGrp/PrincipalBusinessActivityCd` | T9 | 2021–2025 | 37,193 | 44.3% | 16.1% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 |  | 8.6k | 8.9k | 9.4k | 9.1k | 1.2k |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T |  | 36 | 39 | 41 | 44 | 31 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Value    | Filings | Share |
|----------|---------|-------|
| `901101` | 5,233   | 24.5% |
| `541800` | 3,113   | 14.6% |
| `531120` | 2,921   | 13.7% |
| `523000` | 2,663   | 12.5% |
| `525990` | 1,416   | 6.6%  |
| `532000` | 1,352   | 6.3%  |
| `531110` | 1,128   | 5.3%  |
| `620000` | 1,079   | 5.0%  |
| `900099` | 1,058   | 4.9%  |
| `713200` | 589     | 2.8%  |
| `453220` | 287     | 1.3%  |
| `531390` | 273     | 1.3%  |
| `900001` | 229     | 1.1%  |
| `459420` | 34      | 0.2%  |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | FRIENDSHIP COMMUNITY GARDENS INC | 531110 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202631839339301113_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
T9_04_PRINCIPAL_BSNSS_ACTVTY_CD, report type *code*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

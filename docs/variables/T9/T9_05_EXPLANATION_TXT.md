# T9_05_EXPLANATION_TXT

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# T9_05_EXPLANATION_TXT

Explanation

- Description: Explanation

- Table:

  [`T9-P05-T01-SUPPLEMENTAL-INFO-ITMZD`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#t9-p05-t01-supplemental-info-itmzd)
  (many)

- Part: Part V - Supplemental Information

- Location:

  `F990-T-PART-05`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: T9

1 / 1

xpaths observed / mapped

6.6k

filings with a value

2020–2025

tax years observed

1

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values are text, not numbers | 0% of values are numeric |
| ✓ pass | No sign of truncation | longest values do not sit at a common field limit |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990T/ItmzdSupplementalInfoGrp/ExplanationTxt` | many-to-one table, but 88% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990T/ItmzdSupplementalInfoGrp/ExplanationTxt` | T9 | 2020–2025 | 6,573 | 5.48% | 12.1% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 1.3k | 1.4k | 1.3k | 1.3k | 1.1k | 134 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 6 | 6 | 6 | 6 | 5 | 3 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990-T  | 6,573   | 256            | 4,665   |

### Most common values

| Value | Filings | Share |
|----|----|----|
| `THE TAXPAYER DOES NOT HAVE ANY ACTIVITIES GENERATING UNRELATED BUSINESS TAXABLE INCOME (A…` | 1,120 | 36.0% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | METROPOLITAN YOUNG MEN'S CHRISTIAN ASSO… | THE TAXPAYER DOES NOT HAVE ANY ACTIVITIES GENERATING UNRELATED BUSINESS TAXABLE… | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202612159339300156_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
T9_05_EXPLANATION_TXT, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

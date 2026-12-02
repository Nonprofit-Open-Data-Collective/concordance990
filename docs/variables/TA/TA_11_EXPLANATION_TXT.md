# TA_11_EXPLANATION_TXT

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TA_11_EXPLANATION_TXT

Explanation

- Description: Explanation

- Table:

  [`TA-P11-T01-SUPPLEMENTAL-INFO-ITMZD`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#ta-p11-t01-supplemental-info-itmzd)
  (many)

- Part: Part XI - Supplemental Information

- Location:

  `F990-T-SCHED-A-PART-11`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TA

1 / 1

xpaths observed / mapped

1.2k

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
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990TScheduleA/ItmzdSupplementalInfoGrp/ExplanationTxt` | many-to-one table, but 56% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990TScheduleA/ItmzdSupplementalInfoGrp/ExplanationTxt` | TA | 2020–2025 | 1,234 | 0.772% | 22.6% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 304 | 270 | 280 | 197 | 159 | 24 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 1 | 1 | 1 | 1 | 1 | 1 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990-T  | 1,234   | 267            | 4,768   |

### Most common values

| Value | Filings | Share |
|----|----|----|
| `FOR FISCAL YEAR ENDED JUNE 30, 2020, THE TAXPAYER USED THE 520000 NAICS CODE TO CLASSIFY …` | 15 | 8.3% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | Spiritual Leadership Service Internatio… | Partnership: Enterprise Products Partners, L.P. Income from stocks in Enterpris… | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202621259339301017_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TA_11_EXPLANATION_TXT, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

# TA_07_INCOME_TYPE_DESC

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TA_07_INCOME_TYPE_DESC

Type of income

- Description: Type of income

- Table:

  [`TA-P07-T02-INVEST-INCOME-501C7-9-17-INVESTMENT-INCM-SECT`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#ta-p07-t02-invest-income-501c7-9-17-investment-incm-sect)
  (many)

- Part: Part VII - Investment Income of a Section 501(c)(7), (9),
  or (17) Organization

- Location:

  `F990-T-SCHED-A-PART-07`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TA

1 / 1

xpaths observed / mapped

1.6k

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
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990TScheduleA/InvestmentIncmSect501c7917Grp/IncomeTypeDesc` | many-to-one table, but 67% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990TScheduleA/InvestmentIncmSect501c7917Grp/IncomeTypeDesc` | TA | 2020–2025 | 1,606 | 1.71% | 24.0% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 225 | 284 | 322 | 362 | 352 | 61 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 1 | 1 | 1 | 2 | 2 | 2 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990-T  | 1,606   | 18             | 76      |

### Most common values

| Value | Filings | Share |
|-------|---------|-------|
| `N/A` | 304     | 36.9% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | ROSEBURG CHRISTIAN FELLOWSHIP | RENTAL INCOME | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202642059339300204_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TA_07_INCOME_TYPE_DESC, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

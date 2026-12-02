# TA_00_TRADE_OR_BUSINESS_DESC

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TA_00_TRADE_OR_BUSINESS_DESC

Unrelated tax or business description

- Description: Unrelated tax or business description

- Table:

  [`TA-P00-T01-HEADER`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#ta-p00-t01-header)
  (many)

- Part: Heading (items A-D)

- Location:

  `F990-T-SCHED-A-PART-00`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TA

1 / 1

xpaths observed / mapped

104k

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
| ⓘ info | No sign of truncation | IRS990TScheduleA/TradeOrBusinessDesc: longest value is exactly 100 characters |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990TScheduleA/TradeOrBusinessDesc` | many-to-one table, but 85% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990TScheduleA/TradeOrBusinessDesc` | TA | 2020–2025 | 103,661 | 87.6% | 15.4% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 20k | 21k | 20k | 21k | 18k | 3.4k |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 89 | 89 | 90 | 89 | 88 | 84 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990-T  | 103,661 | 26             | 100     |

### Most common values

| Value                         | Filings | Share |
|-------------------------------|---------|-------|
| `UNRELATED BUSINESS ACTIVITY` | 8,048   | 38.9% |
| `ADVERTISING`                 | 3,694   | 17.9% |
| `PARTNERSHIP INVESTMENTS`     | 1,379   | 6.7%  |
| `INVESTMENTS`                 | 1,300   | 6.3%  |
| `NONE`                        | 1,166   | 5.6%  |
| `INVESTMENT ACTIVITIES`       | 1,075   | 5.2%  |
| `RENTAL INCOME`               | 1,025   | 5.0%  |
| `INVESTMENT IN PARTNERSHIPS`  | 978     | 4.7%  |
| `Advertising`                 | 868     | 4.2%  |
| `RENTAL`                      | 685     | 3.3%  |
| `0`                           | 217     | 1.0%  |
| `N/A`                         | 193     | 0.9%  |
| `ADVERTISING INCOME`          | 22      | 0.1%  |
| `INVESTMENT INCOME`           | 22      | 0.1%  |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | THE NEIGHBORHOOD CHURCH | UNRELATED BUSINESS ACTIVITY | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202611329339300546_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TA_00_TRADE_OR_BUSINESS_DESC, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

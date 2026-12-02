# TA_09_ADVERTISED_PRDCL_NAME_TXT

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TA_09_ADVERTISED_PRDCL_NAME_TXT

Name of periodical containing advertising

- Description: Name of periodical containing advertising

- Table:

  [`TA-P09-T02-ADVERTISING-INCOME-INCM-PERIODICAL`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#ta-p09-t02-advertising-income-incm-periodical)
  (many)

- Part: Part IX - Advertising Income

- Location:

  `F990-T-SCHED-A-PART-09-LINE-01A`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TA

1 / 1

xpaths observed / mapped

10k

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
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990TScheduleA/AdvertisingIncmPeriodicalGrp/AdvertisedPeriodicalNameTxt` | many-to-one table, but 72% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990TScheduleA/AdvertisingIncmPeriodicalGrp/AdvertisedPeriodicalNameTxt` | TA | 2020–2025 | 10,320 | 8.61% | 12.7% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 2.0k | 2.1k | 2.1k | 2.0k | 1.8k | 331 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 9 | 9 | 9 | 9 | 9 | 8 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990-T  | 10,320  | 17             | 95      |

### Most common values

| Value         | Filings | Share |
|---------------|---------|-------|
| `ADVERTISING` | 542     | 35.6% |
| `NEWSLETTER`  | 219     | 14.4% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | Muskies Inc | MAGAZINE | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202612679339300001_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TA_09_ADVERTISED_PRDCL_NAME_TXT, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

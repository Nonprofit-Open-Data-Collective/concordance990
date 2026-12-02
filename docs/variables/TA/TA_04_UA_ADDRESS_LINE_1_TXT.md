# TA_04_UA_ADDRESS_LINE_1_TXT

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TA_04_UA_ADDRESS_LINE_1_TXT

Address line 1

- Description: Address line 1

- Table:

  [`TA-P04-T02-RENT-INCOME-PROPERTY`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#ta-p04-t02-rent-income-property)
  (many)

- Part: Part IV - Rent Income (From Real Property and Personal Property
  Leased With Real Property)

- Location:

  `F990-T-SCHED-A-PART-04`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TA

1 / 1

xpaths observed / mapped

12k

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
| ⓘ info | No sign of truncation | IRS990TScheduleA/RentIncomePropertyGrp/USAddress/AddressLine1Txt: longest value is exactly 35 characters |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990TScheduleA/RentIncomePropertyGrp/USAddress/AddressLine1Txt` | many-to-one table, but 71% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990TScheduleA/RentIncomePropertyGrp/USAddress/AddressLine1Txt` | TA | 2020–2025 | 11,978 | 10.4% | 13.3% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 2.2k | 2.4k | 2.4k | 2.4k | 2.1k | 533 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 10 | 10 | 10 | 10 | 10 | 13 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990-T  | 11,978  | 18             | 35      |

### Most common values

| Value | Filings | Share |
|-------|---------|-------|
| `N/A` | 21      | 11.8% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | SENIOR CITIZENS DOLLAR A MONTH CLUB | 130 GRANGEVILLE TRUCK RTE | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202601359339301665_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TA_04_UA_ADDRESS_LINE_1_TXT, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

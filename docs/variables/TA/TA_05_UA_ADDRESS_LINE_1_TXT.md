# TA_05_UA_ADDRESS_LINE_1_TXT

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TA_05_UA_ADDRESS_LINE_1_TXT

Address line 1

- Description: Address line 1

- Table:

  [`TA-P05-T02-DEBT-FINANCED-INCOME-UNRELATED-PROP`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#ta-p05-t02-debt-financed-income-unrelated-prop)
  (many)

- Part: Part V - Unrelated Debt-Financed Income

- Location:

  `F990-T-SCHED-A-PART-05`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TA

1 / 1

xpaths observed / mapped

8.6k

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
| ⓘ info | No sign of truncation | IRS990TScheduleA/UnrelatedDebtFinancedPropGrp/USAddress/AddressLine1Txt: longest value is exactly 35 characters |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990TScheduleA/UnrelatedDebtFinancedPropGrp/USAddress/AddressLine1Txt` | many-to-one table, but 76% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990TScheduleA/UnrelatedDebtFinancedPropGrp/USAddress/AddressLine1Txt` | TA | 2020–2025 | 8,637 | 6.42% | 13.9% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 2.2k | 1.7k | 1.6k | 1.6k | 1.3k | 292 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 10 | 7 | 7 | 7 | 6 | 7 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990-T  | 8,637   | 18             | 35      |

### Most common values

| Value                            | Filings | Share |
|----------------------------------|---------|-------|
| `SECURITIES PURCHASED ON MARGIN` | 23      | 14.5% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | IRVINE CANAAN CHRISTIAN COMMUNITY CHURCH | 16808 ARMSTRONG AVE | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202640699339300609_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TA_05_UA_ADDRESS_LINE_1_TXT, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

# TA_08_GROSS_INCOME_ACTY_NOT_UBI

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TA_08_GROSS_INCOME_ACTY_NOT_UBI

Gross income - activity not unrelated business

- Description: Gross income - activity not unrelated business

- Table:

  [`TA-P08-T01-EXPLOITED-ACTIVITY-INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#ta-p08-t01-exploited-activity-income)
  (many)

- Part: Part VIII - Exploited Exempt Activity Income, Other Than
  Advertising Income

- Location:

  `F990-T-SCHED-A-PART-08-LINE-05`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TA

1 / 1

xpaths observed / mapped

6.7k

filings with a value

2020–2025

tax years observed

1

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values parse as numbers | 100.0% of values are numeric |
| ⓘ info | Sign convention | 0.0% of values are negative (fine for net amounts) |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990TScheduleA/GrossIncomeActyNotUBIAmt` | many-to-one table, but 63% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990TScheduleA/GrossIncomeActyNotUBIAmt` | TA | 2020–2025 | 6,662 | 7.51% | 28.3% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 950 | 1.1k | 1.2k | 1.7k | 1.5k | 136 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 4 | 5 | 6 | 7 | 8 | 3 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25 | Median | P75 | P99     |
|--------|---------|-----------|--------|------------|-----|--------|-----|---------|
| 990-T  | 6,662   | 100.0%    | 98.1%  | 0.0%       | 0   | 0      | 0   | 308,984 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | INDEPENDENT SECTOR | 0 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202632659339300408_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TA_08_GROSS_INCOME_ACTY_NOT_UBI, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

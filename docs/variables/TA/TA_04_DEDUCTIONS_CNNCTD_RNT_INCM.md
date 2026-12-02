# TA_04_DEDUCTIONS_CNNCTD_RNT_INCM

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TA_04_DEDUCTIONS_CNNCTD_RNT_INCM

Deductions directly connected to rent income

- Description: Deductions directly connected to rent income

- Table:

  [`TA-P04-T02-RENT-INCOME-PROPERTY`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#ta-p04-t02-rent-income-property)
  (many)

- Part: Part IV - Rent Income (From Real Property and Personal Property
  Leased With Real Property)

- Location:

  `F990-T-SCHED-A-PART-04-LINE-04`

- Type: numeric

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
| ✓ pass | Values parse as numbers | 100.0% of values are numeric |
| ✓ pass | No sudden change in the median between adjacent years | largest change 1.4x (IRS990TScheduleA/RentIncomePropertyGrp/DeductionsConnectedRentIncmAmt, 990T, TY2024) |
| ✓ pass | Pooled xpaths are on the same scale (same return type) | largest ratio of medians between xpaths: 1.0x |
| ⓘ info | Sign convention | 0.0% of values are negative (fine for net amounts) |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990TScheduleA/RentIncomePropertyGrp/DeductionsConnectedRentIncmAmt` | many-to-one table, but 69% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990TScheduleA/RentIncomePropertyGrp/DeductionsConnectedRentIncmAmt` | TA | 2020–2025 | 10,204 | 8.82% | 13.3% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 1.8k | 2.1k | 2.0k | 2.1k | 1.8k | 401 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 8 | 9 | 9 | 9 | 9 | 10 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25   | Median | P75    | P99     |
|--------|---------|-----------|--------|------------|-------|--------|--------|---------|
| 990-T  | 10,204  | 100.0%    | 29.9%  | 0.0%       | 1,253 | 10,658 | 43,816 | 624,184 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | THE NEIGHBORHOOD CHURCH | 7208 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202611329339300546_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TA_04_DEDUCTIONS_CNNCTD_RNT_INCM, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

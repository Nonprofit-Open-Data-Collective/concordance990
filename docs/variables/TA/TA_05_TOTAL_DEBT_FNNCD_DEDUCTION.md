# TA_05_TOTAL_DEBT_FNNCD_DEDUCTION

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TA_05_TOTAL_DEBT_FNNCD_DEDUCTION

Total deductions

- Description: Total deductions

- Table:

  [`TA-P05-T02-DEBT-FINANCED-INCOME-UNRELATED-PROP`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#ta-p05-t02-debt-financed-income-unrelated-prop)
  (many)

- Part: Part V - Unrelated Debt-Financed Income

- Location:

  `F990-T-SCHED-A-PART-05-LINE-03C`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TA

1 / 1

xpaths observed / mapped

9.3k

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
| ✓ pass | No sudden change in the median between adjacent years | largest change 1.2x (IRS990TScheduleA/UnrelatedDebtFinancedPropGrp/TotalDebtFinancedDeductionAmt, 990T, TY2023) |
| ✓ pass | Pooled xpaths are on the same scale (same return type) | largest ratio of medians between xpaths: 1.0x |
| ⓘ info | Sign convention | 0.0% of values are negative (fine for net amounts) |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990TScheduleA/UnrelatedDebtFinancedPropGrp/TotalDebtFinancedDeductionAmt` | many-to-one table, but 76% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990TScheduleA/UnrelatedDebtFinancedPropGrp/TotalDebtFinancedDeductionAmt` | TA | 2020–2025 | 9,265 | 7.22% | 12.0% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 1.9k | 2.0k | 1.8k | 1.8k | 1.5k | 323 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 8 | 8 | 8 | 8 | 7 | 8 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25    | Median | P75     | P99       |
|--------|---------|-----------|--------|------------|--------|--------|---------|-----------|
| 990-T  | 9,265   | 100.0%    | 0.5%   | 0.0%       | 17,844 | 48,083 | 146,984 | 2,526,481 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | FRIENDSHIP COMMUNITY GARDENS INC | 16691 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202631839339301113_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TA_05_TOTAL_DEBT_FNNCD_DEDUCTION, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

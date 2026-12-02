# TX_02_TS1SB_TTL_COST_OTHER_BASIS

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_02_TS1SB_TTL_COST_OTHER_BASIS

Total cost or other basis amt

- Description: Total cost or other basis amt (no local IRS schema
  declares this xpath)

- Table:

  [`TX-P02-T00-F1120-SCHEDULE-D`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p02-t00-f1120-schedule-d)
  (one)

- Part: Form 1120 Schedule D - Capital Gains and Losses (corporations)

- Location:

  `F990-T-IRS1120SCHEDULED-PART-02`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

4

filings with a value

2025–2025

tax years observed

0

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values parse as numbers | 100.0% of values are numeric |
| ⓘ info | Sign convention | 0.0% of values are negative (fine for net amounts) |

No flags.

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS1120ScheduleD/TotalSTCGL1099ShowsBasisGrp/TotalCostOrOtherBasisAmt` | TX | 2025–2025 | 4 |  |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 |  |  |  |  |  | 4 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T |  |  |  |  |  | \<1 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25    | Median | P75     | P99     |
|--------|---------|-----------|--------|------------|--------|--------|---------|---------|
| 990-T  | 4       | 100.0%    | 25.0%  | 0.0%       | 55,051 | 96,645 | 138,240 | 178,170 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | INTERNATIONAL ASSOC FOR AQUATIC ANIMAL … | 119 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202632159339300218_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_02_TS1SB_TTL_COST_OTHER_BASIS, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

# TA_03_OTH_INVNTRY_VLTN_METHOD_CD

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TA_03_OTH_INVNTRY_VLTN_METHOD_CD

Other Method of Valuation

- Description: Other Method of Valuation

- Table:

  [`TA-P03-T01-COST-GOODS-SOLD`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#ta-p03-t01-cost-goods-sold)
  (many)

- Part: Part III - Cost of Goods Sold

- Location:

  `F990-T-SCHED-A-PART-03`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TA

1 / 1

xpaths observed / mapped

2.2k

filings with a value

2020–2025

tax years observed

1

open flags

## Checks

### Value checks

| Result | Value check            | Detail                                     |
|--------|------------------------|--------------------------------------------|
| ✓ pass | Small code list        | up to 2 distinct values per xpath and year |
| ✓ pass | Codes share one format | 98% have the shape AAAAA AAAAAAAA AAAAAA   |
| ✓ pass | Consistent letter case | 0.0% of values are lower case              |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990TScheduleA/OthInventoryValuationMethodCd` | many-to-one table, but 75% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990TScheduleA/OthInventoryValuationMethodCd` | TA | 2020–2025 | 2,181 | 1.31% | 5.5% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 540 | 495 | 440 | 350 | 269 | 87 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 2 | 2 | 2 | 2 | 1 | 2 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Value                   | Filings | Share |
|-------------------------|---------|-------|
| `OTHER APPROVED METHOD` | 2,134   | 97.8% |
| (blank)                 | 47      | 2.2%  |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | upRising -A Church Without Walls |  | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202640989339300204_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TA_03_OTH_INVNTRY_VLTN_METHOD_CD, report type *code*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

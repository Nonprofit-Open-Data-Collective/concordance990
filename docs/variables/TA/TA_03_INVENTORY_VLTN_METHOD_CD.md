# TA_03_INVENTORY_VLTN_METHOD_CD

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TA_03_INVENTORY_VLTN_METHOD_CD

Method of Valuation

- Description: Method of Valuation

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

4.4k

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
| ▲ warn | Codes share one format | 82% have the shape AAAAAAAAAAA AA AAAA     |
| ✓ pass | Consistent letter case | 0.0% of values are lower case              |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990TScheduleA/InventoryValuationMethodCd` | many-to-one table, but 78% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990TScheduleA/InventoryValuationMethodCd` | TA | 2020–2025 | 4,375 | 3.52% | 4.3% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 846 | 912 | 880 | 873 | 725 | 139 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 4 | 4 | 4 | 4 | 4 | 3 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Value                                               | Filings | Share |
|-----------------------------------------------------|---------|-------|
| `INVENTORIES AT COST`                               | 3,590   | 82.0% |
| `INVENTORIES AT COST OR MARKET, WHICHEVER IS LOWER` | 790     | 18.0% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | Hilo Orchid Society | INVENTORIES AT COST | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202602459339300200_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TA_03_INVENTORY_VLTN_METHOD_CD, report type *code*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

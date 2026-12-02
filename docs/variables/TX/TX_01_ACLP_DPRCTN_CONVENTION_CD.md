# TX_01_ACLP_DPRCTN_CONVENTION_CD

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_01_ACLP_DPRCTN_CONVENTION_CD

Convention

- Description: Convention

- Table:

  [`TX-P01-T14-F4562-ADS-CLASS-LIFE-PROPERTY`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p01-t14-f4562-ads-class-life-property)
  (many)

- Part: Form 4562 - Depreciation and Amortization

- Location:

  `F990-T-IRS4562-PART-01-LINE-20A`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

57

filings with a value

2020–2025

tax years observed

1

open flags

## Checks

### Value checks

| Result | Value check            | Detail                                     |
|--------|------------------------|--------------------------------------------|
| ✓ pass | Small code list        | up to 3 distinct values per xpath and year |
| ✓ pass | Codes share one format | 100% have the shape AA                     |
| ✓ pass | Consistent letter case | 0.0% of values are lower case              |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS4562/AlternativeDepreciationSystem/ADSClassLifeProperty/DepreciationConventionCd` | many-to-one table, but 60% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS4562/AlternativeDepreciationSystem/ADSClassLifeProperty/DepreciationConventionCd` | TX | 2020–2025 | 57 | 0.0583% | 15.8% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 8 | 11 | 13 | 10 | 12 | 3 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Value | Filings | Share |
|-------|---------|-------|
| `HY`  | 41      | 71.9% |
| `MQ`  | 9       | 15.8% |
| `MM`  | 7       | 12.3% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | Peter & John Radio Fellowship Inc | HY | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202632049339300303_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_01_ACLP_DPRCTN_CONVENTION_CD, report type *code*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

# TX_08_NLNG_NNTXBL_USE_FL_TYPE_CD

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_08_NLNG_NNTXBL_USE_FL_TYPE_CD

\(a\)

- Description: (a)

- Table:

  [`TX-P08-T09-F4136-NONTX-LIQUEFIED-NATURAL-GAS`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p08-t09-f4136-nontx-liquefied-natural-gas)
  (many)

- Part: Form 4136 - Credit for Federal Tax Paid on Fuels

- Location:

  `F990-T-IRS4136-PART-08`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

2

filings with a value

2020–2021

tax years observed

1

open flags

## Checks

### Value checks

| Result | Value check            | Detail                                     |
|--------|------------------------|--------------------------------------------|
| ✓ pass | Small code list        | up to 1 distinct values per xpath and year |
| ✓ pass | Codes share one format | 100% have the shape 99                     |
| ✓ pass | Consistent letter case | 0.0% of values are lower case              |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS4136/NontxLiquefiedNaturalGas/NontaxableUseOfFuelTypeCd` | many-to-one table, but 100% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS4136/NontxLiquefiedNaturalGas/NontaxableUseOfFuelTypeCd` | TX | 2020–2021 | 2 | 0.00419% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 1 | 1 |  |  |  |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | \<1 | \<1 |  |  |  |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Value | Filings | Share  |
|-------|---------|--------|
| `07`  | 2       | 100.0% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2021 | 990T | x1 | Oregon Child Development Coalition | 07 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202243149339301814_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_08_NLNG_NNTXBL_USE_FL_TYPE_CD, report type *code*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

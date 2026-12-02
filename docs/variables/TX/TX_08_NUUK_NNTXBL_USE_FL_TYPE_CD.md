# TX_08_NUUK_NNTXBL_USE_FL_TYPE_CD

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_08_NUUK_NNTXBL_USE_FL_TYPE_CD

\(a\)

- Description: (a)

- Table:

  [`TX-P08-T07-F4136-NONTAXABLE-USE-OF-UNDYED`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p08-t07-f4136-nontaxable-use-of-undyed)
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

5

filings with a value

2020–2023

tax years observed

1

open flags

## Checks

### Value checks

| Result | Value check            | Detail                                     |
|--------|------------------------|--------------------------------------------|
| ✓ pass | Small code list        | up to 2 distinct values per xpath and year |
| ✓ pass | Codes share one format | 100% have the shape 99                     |
| ✓ pass | Consistent letter case | 0.0% of values are lower case              |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS4136/NontaxableUseOfUndyedKerosene/NontaxableUseOfFuelTypeCd` | many-to-one table, but 100% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS4136/NontaxableUseOfUndyedKerosene/NontaxableUseOfFuelTypeCd` | TX | 2020–2023 | 5 | 0.00433% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 1 | 2 | 1 | 1 |  |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | \<1 | \<1 | \<1 | \<1 |  |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Value | Filings | Share |
|-------|---------|-------|
| `13`  | 3       | 60.0% |
| `15`  | 2       | 40.0% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2023 | 990T | x1 | WESTERN NEW ENGLAND UNIVERSITY | 13 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202531349339301743_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_08_NUUK_NNTXBL_USE_FL_TYPE_CD, report type *code*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

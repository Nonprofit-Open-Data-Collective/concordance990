# TX_05_TT_CYGB_ESBC_AMT_AGGRG_GRP

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_05_TT_CYGB_ESBC_AMT_AGGRG_GRP

Tot cygbc or esbc amt aggrgt grp

- Description: Tot cygbc or esbc amt aggrgt grp (no local IRS schema
  declares this xpath)

- Table:

  [`TX-P05-T05-F3800-TOT-CYGBC-OR-ESBC`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p05-t05-f3800-tot-cygbc-or-esbc)
  (many)

- Part: Form 3800 - General Business Credit

- Location:

  `F990-T-IRS3800-PART-05`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

31

filings with a value

2023–2023

tax years observed

1

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values are text, not numbers | 0% of values are numeric |
| ✓ pass | No sign of truncation | longest values do not sit at a common field limit |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS3800/TotCYGBCOrESBCAmtAggrgtGrp` | many-to-one table, but 84% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS3800/TotCYGBCOrESBCAmtAggrgtGrp` | TX | 2023–2023 | 31 | 0.134% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 |  |  |  | 31 |  |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T |  |  |  | \<1 |  |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990-T  | 31      | 0              | 0       |

### Most common values

| Value   | Filings | Share  |
|---------|---------|--------|
| (blank) | 31      | 100.0% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2023 | 990T | x1 | Wildlife Conservation Society |  | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202511329339300441_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_05_TT_CYGB_ESBC_AMT_AGGRG_GRP, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

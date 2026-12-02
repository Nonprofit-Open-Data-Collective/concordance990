# TX_11_RICRITN_BSNSS_NM_LN_2_TXT

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_11_RICRITN_BSNSS_NM_LN_2_TXT

Business name line 2

- Description: Business name line 2

- Table:

  [`TX-P11-T01-F2439`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p11-t01-f2439)
  (many)

- Part: Form 2439 - Notice to Shareholder of Undistributed Long-Term
  Capital Gains

- Location:

  `F990-T-IRS2439-PART-11`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

8

filings with a value

2020–2024

tax years observed

2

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
| `GAP` | ▲ warn | (variable) | no 990T filings in 2023, but filings before and after | open |
| `MANY_NOT_REPEATING` | ⓘ info | `IRS2439/RegInvstCoOrReInvstTrustName/BusinessNameLine2Txt` | many-to-one table, but 100% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS2439/RegInvstCoOrReInvstTrustName/BusinessNameLine2Txt` | TX | 2020–2024 | 8 | 0.00971% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 3 | 2 | 1 |  | 2 |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | \<1 | \<1 | \<1 |  | \<1 |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990-T  | 8       | 20             | 31      |

### Most common values

| Value                            | Filings | Share |
|----------------------------------|---------|-------|
| `Nominee for RMR Mortgage Trust` | 1       | 12.5% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2024 | 990T | x1 | THE STANFORD & JOAN ALEXANDER FOUNDATION | NOMINEE | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202541499339300304_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_11_RICRITN_BSNSS_NM_LN_2_TXT, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

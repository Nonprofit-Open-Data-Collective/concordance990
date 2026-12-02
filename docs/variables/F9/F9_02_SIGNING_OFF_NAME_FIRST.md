# F9_02_SIGNING_OFF_NAME_FIRST

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# F9_02_SIGNING_OFF_NAME_FIRST

Signing officer name

- Description: Signing Officer Name

- Table:

  [`F9-P02-T00-SIGNATURE`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990.html#f9-p02-t00-signature)
  (one)

- Part: Part II - Signature Block

- Location:

  `F990-PC-PART-02`

- Type: text

- Scope: SG – 990 and 990-EZ (signature block)

- Database: F990, F990PF, F990T

- Forms: PC

1 / 1

xpaths observed / mapped

2.0M

filings with a value

2020–2023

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
| `INCIDENCE_BREAK` | ▲ warn | (variable) | 990 fill rate changes up to 4.3x year-on-year (in 2023) | open |
| `INCIDENCE_BREAK` | ▲ warn | (variable) | 990T fill rate changes up to 7.2x year-on-year (in 2023) | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `SigningOfficerGrp/PersonFullName/PersonFirstNm` | PC | 2020–2023 | 1,951,590 | 29.1% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’09 | ’10 | ’11 | ’12 | ’13 | ’14 | ’15 | ’16 | ’17 | ’18 | ’19 | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|
| x1 |  |  |  |  |  |  |  |  |  |  |  | 564k | 597k | 588k | 202k |  |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| 990 |  |  |  |  |  |  |  |  |  |  |  | 94 | 94 | 89 | 21 |  |  |
| 990-EZ |  |  |  |  |  |  |  |  |  |  |  | 88 | 81 | 78 | 39 |  |  |
| 990-PF |  |  |  |  |  |  |  |  |  |  |  | 79 | 80 | 77 | 36 |  |  |
| 990-T |  |  |  |  |  |  |  |  |  |  |  | 98 | 97 | 90 | 12 |  |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings   | Average length | Longest |
|--------|-----------|----------------|---------|
| 990    | 1,002,473 | 6              | 20      |
| 990-EZ | 555,442   | 6              | 20      |
| 990-PF | 324,945   | 6              | 20      |
| 990-T  | 68,707    | 6              | 20      |

### Most common values

| Value      | Filings | Share |
|------------|---------|-------|
| `JOHN`     | 30,839  | 15.2% |
| `DAVID`    | 28,081  | 13.8% |
| `MICHAEL`  | 27,808  | 13.7% |
| `ROBERT`   | 25,350  | 12.5% |
| `JAMES`    | 21,184  | 10.4% |
| `WILLIAM`  | 15,792  | 7.8%  |
| `RICHARD`  | 14,981  | 7.4%  |
| `MARK`     | 14,763  | 7.3%  |
| `THOMAS`   | 12,040  | 5.9%  |
| `JENNIFER` | 8,020   | 3.9%  |
| `JOSEPH`   | 1,901   | 0.9%  |
| `John`     | 920     | 0.5%  |
| `Michael`  | 881     | 0.4%  |
| `BRENT`    | 364     | 0.2%  |
| `PAUL`     | 300     | 0.1%  |
| `SCOTT`    | 161     | 0.1%  |
| `PETER`    | 17      | 0.0%  |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2023 | 990EZ | x1 | GLENFIELD HOUSING AUTHORITY | AMY | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202420959349201422_public.xml) |

Evidence: e-filed returns TY2009–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
F9_02_SIGNING_OFF_NAME_FIRST, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

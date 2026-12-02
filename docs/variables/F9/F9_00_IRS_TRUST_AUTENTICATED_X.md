# F9_00_IRS_TRUST_AUTENTICATED_X

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# F9_00_IRS_TRUST_AUTENTICATED_X

Authentication assurance level

- Description: Verification

- Table:

  [`F9-P00-T00-HEADER`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990.html#f9-p00-t00-header)
  (one)

- Part: Heading (items A-O)

- Location:

  `F990-PC-PART-00-X`

- Type: text

- Scope: HD – header (all returns)

- Database: F990, F990PF, F990T

- Forms: PC

1 / 1

xpaths observed / mapped

1.5M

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
| `INCIDENCE_BREAK` | ▲ warn | (variable) | 990 fill rate changes up to 4.6x year-on-year (in 2023) | open |
| `INCIDENCE_BREAK` | ▲ warn | (variable) | 990T fill rate changes up to 6.9x year-on-year (in 2023) | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `AdditionalFilerInformation/TrustedCustomerGrp/AuthenticationAssuranceLevelCd` | PC | 2020–2023 | 1,501,786 | 20.7% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’09 | ’10 | ’11 | ’12 | ’13 | ’14 | ’15 | ’16 | ’17 | ’18 | ’19 | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|
| x1 |  |  |  |  |  |  |  |  |  |  |  | 434k | 465k | 458k | 144k |  |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| 990 |  |  |  |  |  |  |  |  |  |  |  | 71 | 71 | 68 | 15 |  |  |
| 990-EZ |  |  |  |  |  |  |  |  |  |  |  | 72 | 70 | 67 | 28 |  |  |
| 990-PF |  |  |  |  |  |  |  |  |  |  |  | 58 | 57 | 56 | 25 |  |  |
| 990-T |  |  |  |  |  |  |  |  |  |  |  | 73 | 73 | 67 | 10 |  |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990    | 755,602 | 4              | 4       |
| 990-EZ | 461,067 | 4              | 4       |
| 990-PF | 233,789 | 4              | 4       |
| 990-T  | 51,305  | 4              | 4       |

### Most common values

| Value  | Filings   | Share |
|--------|-----------|-------|
| `AAL1` | 1,288,201 | 85.8% |
| `AAL2` | 213,585   | 14.2% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2023 | 990 | x1 | WESTGATE HOMEOWNERS ASSOCIATION INC | AAL2 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202430969349300628_public.xml) |

Evidence: e-filed returns TY2009–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
F9_00_IRS_TRUST_AUTENTICATED_X, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

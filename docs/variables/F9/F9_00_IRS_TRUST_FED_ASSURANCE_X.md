# F9_00_IRS_TRUST_FED_ASSURANCE_X

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# F9_00_IRS_TRUST_FED_ASSURANCE_X

Federated assurance level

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

459k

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
| `INCIDENCE_BREAK` | ▲ warn | (variable) | 990 fill rate changes up to 3.9x year-on-year (in 2023) | open |
| `INCIDENCE_BREAK` | ▲ warn | (variable) | 990T fill rate changes up to 3.4x year-on-year (in 2023) | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `AdditionalFilerInformation/TrustedCustomerGrp/FederatedAssuranceLevelCd` | PC | 2020–2023 | 458,932 | 6.6% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’09 | ’10 | ’11 | ’12 | ’13 | ’14 | ’15 | ’16 | ’17 | ’18 | ’19 | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|
| x1 |  |  |  |  |  |  |  |  |  |  |  | 136k | 141k | 137k | 46k |  |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| 990 |  |  |  |  |  |  |  |  |  |  |  | 20 | 20 | 19 | 5 |  |  |
| 990-EZ |  |  |  |  |  |  |  |  |  |  |  | 29 | 25 | 24 | 10 |  |  |
| 990-PF |  |  |  |  |  |  |  |  |  |  |  | 16 | 16 | 15 | 7 |  |  |
| 990-T |  |  |  |  |  |  |  |  |  |  |  | 14 | 15 | 13 | 4 |  |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990    | 215,256 | 4              | 4       |
| 990-EZ | 169,701 | 4              | 4       |
| 990-PF | 63,267  | 4              | 4       |
| 990-T  | 10,708  | 4              | 4       |

### Most common values

| Value  | Filings | Share  |
|--------|---------|--------|
| `FAL1` | 458,932 | 100.0% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2023 | 990EZ | x1 | Lake Shore Educational Inst Alumni Assn | FAL1 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202420759349200502_public.xml) |

Evidence: e-filed returns TY2009–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
F9_00_IRS_TRUST_FED_ASSURANCE_X, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

# TX_07_SPYAA_TAX_YEAR_END_DT

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_07_SPYAA_TAX_YEAR_END_DT

Tax year end dt

- Description: Tax year end dt (no local IRS schema declares this xpath)

- Table:

  [`TX-P07-T00-F4626`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p07-t00-f4626)
  (one)

- Part: Form 4626 - Alternative Minimum Tax (corporations)

- Location:

  `F990-T-IRS4626-PART-07`

- Type: date

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

16

filings with a value

2023–2023

tax years observed

0

open flags

## Checks

### Value checks

| Result | Value check     | Detail                       |
|--------|-----------------|------------------------------|
| ✓ pass | One date format | 100.0% use date (YYYY-MM-DD) |

No flags.

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS4626/ApplcblCorpDeterminationGrp/SecondPrecYrAnnualAFSIGrp/TaxYearEndDt` | TX | 2023–2023 | 16 | 0.0693% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 |  |  |  | 16 |  |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T |  |  |  | \<1 |  |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Format       | Filings | Share  |
|--------------|---------|--------|
| `9999-99-99` | 16      | 100.0% |

Format of the values: `9` a digit, `A` a letter.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2023 | 990T | x1 | THE ANNUNZIATA FAMILY FOUNDATION INC | 2021-12-31 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202441319339300649_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_07_SPYAA_TAX_YEAR_END_DT, report type *date*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

# TX_08_ALTERNATIVE_FL_RGSTRTN_NUM

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_08_ALTERNATIVE_FL_RGSTRTN_NUM

Registration no. for alternative fuel credit and alternative fuel
mixture credit

- Description: Registration no. for alternative fuel credit and
  alternative fuel mixture credit

- Table:

  [`TX-P08-T00-F4136`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p08-t00-f4136)
  (one)

- Part: Form 4136 - Credit for Federal Tax Paid on Fuels

- Location:

  `F990-T-IRS4136-PART-08-LINE-12`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

18

filings with a value

2020–2024

tax years observed

0

open flags

## Checks

### Value checks

| Result | Value check             | Detail                      |
|--------|-------------------------|-----------------------------|
| ⚠ fail | Values parse as numbers | 22.2% of values are numeric |

No flags.

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS4136/AlternativeFuelRegistrationNum` | TX | 2020–2024 | 18 | 0.00486% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 7 | 4 | 4 | 2 | 1 |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | \<1 | \<1 | \<1 | \<1 | \<1 |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25 | Median | P75 | P99 |
|----|----|----|----|----|----|----|----|----|
| 990-T | 18 | 22.2% | 0.0% | 0.0% | 2,008,002,882 | 2,008,002,882 | 2,008,002,882 | 2,008,002,882 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2024 | 990T | x1 | JOHNS HOPKINS UNIVERSITY | SEESTATEMENT | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202601359339302760_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_08_ALTERNATIVE_FL_RGSTRTN_NUM, report type *number*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

# T9_04_FOREIGN_TRUST_QUESTION_X

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# T9_04_FOREIGN_TRUST_QUESTION_X

Receive distribution from, or grantor of, or transferor to a foreign
trust?

- Description: Receive distribution from, or grantor of, or transferor
  to a foreign trust?

- Table:

  [`T9-P04-T00-STATEMENTS`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#t9-p04-t00-statements)
  (one)

- Part: Part IV - Statements Regarding Certain Activities and Other
  Information

- Location:

  `F990-T-PART-04-LINE-02`

- Type: checkbox

- Scope: T – 990-T

- Database: F990T

- Forms: T9

1 / 1

xpaths observed / mapped

115k

filings with a value

2020–2025

tax years observed

0

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values are checkbox codes | 100.0% of values are X / true / false / 1 / 0 |
| ⓘ info | Meaning of a blank | 100% of values are explicit false/0, so a missing value is not the same as unchecked |
| ✓ pass | Element names agree in polarity | all element names have the same polarity |

No flags.

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990T/ForeignTrustQuestionInd` | T9 | 2020–2025 | 115,340 | 97.9% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 23k | 24k | 22k | 23k | 20k | 3.9k |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 99 | 99 | 99 | 98 | 98 | 97 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Value   | Filings | Share |
|---------|---------|-------|
| `0`     | 60,828  | 52.7% |
| `false` | 54,372  | 47.1% |
| `1`     | 87      | 0.1%  |
| `true`  | 53      | 0.0%  |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | THE HAROLD BANKS JUNIOR GOLF FOUNDATION | false | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202621009339300212_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
T9_04_FOREIGN_TRUST_QUESTION_X, report type *checkbox*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

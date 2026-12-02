# F9_02_PREP_PERS_SIGNTR_DATE

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# F9_02_PREP_PERS_SIGNTR_DATE

Preparer signature date

- Description: Date of Paid Preparer's Signature

- Table:

  [`F9-P02-T00-SIGNATURE`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990.html#f9-p02-t00-signature)
  (one)

- Part: Part II - Signature Block

- Location:

  `F990-PC-PART-02`

- Type: date

- Scope: SG – 990 and 990-EZ (signature block)

- Database: F990, F990PF, F990T

- Forms: PC

2 / 2

xpaths observed / mapped

4.2M

filings with a value

2009–2025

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
| x1 | `Preparer/DatePrepared` | PC | 2009–2012 | 406,956 | 50% |  |
| x2 | `PreparerPersonGrp/PreparationDt` | PC | 2013–2025 | 3,807,512 | 62.4% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’09 | ’10 | ’11 | ’12 | ’13 | ’14 | ’15 | ’16 | ’17 | ’18 | ’19 | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|
| x1 | 20k | 98k | 132k | 157k |  |  |  |  |  |  |  |  |  |  |  |  |  |
| x2 |  |  |  |  | 179k | 205k | 229k | 249k | 275k | 299k | 323k | 384k | 414k | 433k | 445k | 369k | 2.4k |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| 990 | 36 | 45 | 47 | 50 | 51 | 53 | 55 | 58 | 59 | 61 | 63 | 63 | 65 | 66 | 68 | 68 |  |
| 990-EZ | 45 | 52 | 52 | 54 | 55 | 57 | 58 | 60 | 61 | 61 | 61 | 59 | 55 | 55 | 55 | 54 |  |
| 990-PF | 35 | 41 | 41 | 43 | 41 | 43 | 46 | 48 | 51 | 55 | 56 | 58 | 59 | 61 | 62 | 63 |  |
| 990-T |  |  |  |  |  |  |  |  |  |  |  | 54 | 57 | 59 | 64 | 65 | 59 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Format       | Filings   | Share  |
|--------------|-----------|--------|
| `9999-99-99` | 4,214,468 | 100.0% |

Format of the values: `9` a digit, `A` a letter.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x2 | THE HAROLD BANKS JUNIOR GOLF FOUNDATION | 2026-04-10 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202621009339300212_public.xml) |
| 2012 | 990EZ | x1 | ART FORMS & THEATRE CONCEPTS INC | 2013-03-27 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/201300869349200115_public.xml) |

Evidence: e-filed returns TY2009–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
F9_02_PREP_PERS_SIGNTR_DATE, report type *date*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

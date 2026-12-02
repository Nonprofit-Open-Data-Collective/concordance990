# F9_00_RETURN_TIME_STAMP

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# F9_00_RETURN_TIME_STAMP

Return time stamp

- Description: The date and time when the return was created

- Table:

  [`F9-P00-T00-HEADER`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990.html#f9-p00-t00-header)
  (one)

- Part: Heading (items A-O)

- Location:

  `F990-PC-PART-00-LINE-00`

- Type: date

- Scope: HD – header (all returns)

- Database: F990, F990PF, F990T

- Forms: PC

2 / 2

xpaths observed / mapped

7.2M

filings with a value

2009–2025

tax years observed

0

open flags

## Checks

### Value checks

| Result | Value check     | Detail               |
|--------|-----------------|----------------------|
| ✓ pass | One date format | 100.0% use timestamp |

No flags.

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `Timestamp` | PC | 2009–2012 | 852,246 | 100% |  |
| x2 | `ReturnTs` | PC | 2013–2025 | 6,396,976 | 100% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’09 | ’10 | ’11 | ’12 | ’13 | ’14 | ’15 | ’16 | ’17 | ’18 | ’19 | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|
| x1 | 51k | 212k | 276k | 313k |  |  |  |  |  |  |  |  |  |  |  |  |  |
| x2 |  |  |  |  | 349k | 388k | 417k | 437k | 469k | 496k | 524k | 628k | 682k | 701k | 709k | 592k | 4.0k |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| 990 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 |  |
| 990-EZ | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 |  |
| 990-PF | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 | 100 |  |
| 990-T |  |  |  |  |  |  |  |  |  |  |  | 100 | 100 | 100 | 100 | 100 | 100 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Format                      | Filings   | Share |
|-----------------------------|-----------|-------|
| `9999-99-99A99:99:99-99:99` | 7,140,181 | 98.5% |
| `9999-99-99A99:99:99A`      | 79,422    | 1.1%  |
| `9999-99-99A99:99:99+99:99` | 29,619    | 0.4%  |

Format of the values: `9` a digit, `A` a letter.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x2 | THE HAROLD BANKS JUNIOR GOLF FOUNDATION | 2026-04-10T15:52:37-06:00 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202621009339300212_public.xml) |
| 2012 | 990EZ | x1 | ART FORMS & THEATRE CONCEPTS INC | 2013-03-27T19:25:30-05:00 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/201300869349200115_public.xml) |

Evidence: e-filed returns TY2009–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
F9_00_RETURN_TIME_STAMP, report type *date*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

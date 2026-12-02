# T9_00_UA_CITY_NM

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# T9_00_UA_CITY_NM

City

- Description: City

- Table:

  [`T9-P00-T00-HEADER`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#t9-p00-t00-header)
  (one)

- Part: Heading (items A-J)

- Location:

  `F990-T-PART-00`

- Type: text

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
| ✓ pass | Values are text, not numbers | 0% of values are numeric |
| ✓ pass | No sign of truncation | longest values do not sit at a common field limit |

No flags.

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990T/BooksInCareOfDetail/USAddress/CityNm` | T9 | 2020–2025 | 115,212 | 99% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 22k | 23k | 22k | 23k | 20k | 4.0k |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 98 | 98 | 98 | 99 | 99 | 98 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990-T  | 115,212 | 9              | 22      |

### Most common values

| Value           | Filings | Share |
|-----------------|---------|-------|
| `NEW YORK`      | 3,527   | 27.4% |
| `WASHINGTON`    | 1,448   | 11.2% |
| `CHICAGO`       | 1,386   | 10.8% |
| `BOSTON`        | 1,200   | 9.3%  |
| `LOS ANGELES`   | 1,025   | 8.0%  |
| `ATLANTA`       | 954     | 7.4%  |
| `DALLAS`        | 846     | 6.6%  |
| `SAN FRANCISCO` | 810     | 6.3%  |
| `COLUMBUS`      | 644     | 5.0%  |
| `ST LOUIS`      | 475     | 3.7%  |
| `HOUSTON`       | 325     | 2.5%  |
| `KANSAS CITY`   | 153     | 1.2%  |
| `CHATTANOOGA`   | 45      | 0.3%  |
| `NASHVILLE`     | 22      | 0.2%  |
| `TOPEKA`        | 22      | 0.2%  |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | HOUSE A VET | PALM CITY | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202611349339301556_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
T9_00_UA_CITY_NM, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

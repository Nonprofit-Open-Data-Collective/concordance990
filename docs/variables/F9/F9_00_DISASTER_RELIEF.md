# F9_00_DISASTER_RELIEF

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# F9_00_DISASTER_RELIEF

Disaster relief text

- Description: Disaster relief text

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

2 / 2

xpaths observed / mapped

6.4k

filings with a value

2009–2025

tax years observed

3

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values are text, not numbers | 0% of values are numeric |
| ⓘ info | No sign of truncation | DisasterReliefTxt: longest value is exactly 100 characters |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `INCIDENCE_BREAK` | ▲ warn | (variable) | 990 fill rate changes up to 17.9x year-on-year (in 2011,2012,2016,2017) | open |
| `INCIDENCE_BREAK` | ▲ warn | (variable) | 990PF fill rate changes up to 7.5x year-on-year (in 2016,2017,2020) | open |
| `INCIDENCE_BREAK` | ▲ warn | (variable) | 990T fill rate changes up to 6.5x year-on-year (in 2025) | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `DisasterRelief` | PC | 2009–2012 | 242 | 0.0108% |  |
| x2 | `DisasterReliefTxt` | PC | 2013–2025 | 6,155 | 0.366% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’09 | ’10 | ’11 | ’12 | ’13 | ’14 | ’15 | ’16 | ’17 | ’18 | ’19 | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|
| x1 | 3 | 16 | 189 | 34 |  |  |  |  |  |  |  |  |  |  |  |  |  |
| x2 |  |  |  |  | 38 | 67 | 30 | 265 | 58 | 59 | 230 | 766 | 436 | 850 | 1.2k | 2.2k | 3 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| 990 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 |  |
| 990-EZ | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 |  |
| 990-PF | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 | 1 |  |
| 990-T |  |  |  |  |  |  |  |  |  |  |  | \<1 | \<1 | \<1 | \<1 | \<1 | \<1 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990    | 2,455   | 30             | 100     |
| 990-EZ | 1,434   | 31             | 100     |
| 990-PF | 2,256   | 29             | 100     |
| 990-T  | 252     | 26             | 100     |

### Most common values

| Value                     | Filings | Share |
|---------------------------|---------|-------|
| `LOS ANGELES COUNTY FIRE` | 364     | 14.2% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x2 | HaOhr Hamufatz Inc | LOS ANGELES FIRES & WINDSTORM | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202612029339300211_public.xml) |
| 2012 | 990 | x1 | ASSOCIATION OF LEGAL ADMINISTRATORS | EXTENDED UNTIL 11/15/13 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/201303169349303050_public.xml) |

Evidence: e-filed returns TY2009–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
F9_00_DISASTER_RELIEF, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

# TX_01_MTHBUP_PROPERTY_DESC

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_01_MTHBUP_PROPERTY_DESC

Type of property

- Description: Type of property

- Table:

  [`TX-P01-T05-F4562-MORE-THAN-HALF-BUSINESS`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p01-t05-f4562-more-than-half-business)
  (many)

- Part: Form 4562 - Depreciation and Amortization

- Location:

  `F990-T-IRS4562-PART-01-LINE-26A`

- Type: text

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

938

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
| x1 | `IRS4562/MoreThanHalfBusinessUseProp/PropertyDesc` | TX | 2020–2025 | 938 | 0.806% | 50.1% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 | 178 | 183 | 175 | 185 | 166 | 51 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T | 1 | 1 | 1 | 1 | 1 | 1 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | Average length | Longest |
|--------|---------|----------------|---------|
| 990-T  | 938     | 16             | 20      |

### Most common values

| Value | Filings | Share |
|-------|---------|-------|
| `VAN` | 37      | 19.8% |

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | UNITED IN CHRIST MINISTRY WORLDWIDE | VEHICLE- BELIZE | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202611619339300101_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_01_MTHBUP_PROPERTY_DESC, report type *text*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

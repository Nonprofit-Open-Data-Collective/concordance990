# T9_04_AVLBL_PST_2017_NL_CRRYVR

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# T9_04_AVLBL_PST_2017_NL_CRRYVR

Available post-2017 NOL carryover

- Description: Available post-2017 NOL carryover

- Table:

  [`T9-P04-T01-STATEMENTS-POST-2017-NOL-CARRYOVER`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#t9-p04-t01-statements-post-2017-nol-carryover)
  (many)

- Part: Part IV - Statements Regarding Certain Activities and Other
  Information

- Location:

  `F990-T-PART-04-LINE-05`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: T9

1 / 1

xpaths observed / mapped

37k

filings with a value

2021–2025

tax years observed

1

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values parse as numbers | 100.0% of values are numeric |
| ✓ pass | No sudden change in the median between adjacent years | largest change 1.2x (IRS990T/Post2017NOLCarryoverGrp/AvlblPost2017NOLCarryoverAmt, 990T, TY2022) |
| ✓ pass | Pooled xpaths are on the same scale (same return type) | largest ratio of medians between xpaths: 1.0x |
| ⓘ info | Sign convention | 0.1% of values are negative (fine for net amounts) |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS990T/Post2017NOLCarryoverGrp/AvlblPost2017NOLCarryoverAmt` | many-to-one table, but 84% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS990T/Post2017NOLCarryoverGrp/AvlblPost2017NOLCarryoverAmt` | T9 | 2021–2025 | 37,193 | 44.3% | 16.1% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 |  | 8.6k | 8.9k | 9.4k | 9.1k | 1.2k |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T |  | 36 | 39 | 41 | 44 | 31 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25   | Median | P75     | P99       |
|--------|---------|-----------|--------|------------|-------|--------|---------|-----------|
| 990-T  | 37,193  | 100.0%    | 2.4%   | 0.1%       | 7,459 | 43,214 | 209,932 | 4,115,879 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | WILDWOOD HILLS INC | 110965 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202631949339300283_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
T9_04_AVLBL_PST_2017_NL_CRRYVR, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

# TX_07_TPY_EXM_ENT_SBJ_TX_SCT_511

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_07_TPY_EXM_ENT_SBJ_TX_SCT_511

Tax exempt ent subj tx sect 511 amt

- Description: Tax exempt ent subj tx sect 511 amt (no local IRS schema
  declares this xpath)

- Table:

  [`TX-P07-T00-F4626`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p07-t00-f4626)
  (one)

- Part: Form 4626 - Alternative Minimum Tax (corporations)

- Location:

  `F990-T-IRS4626-PART-07`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

3

filings with a value

2023–2023

tax years observed

0

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values parse as numbers | 100.0% of values are numeric |
| ⓘ info | Sign convention | 66.7% of values are negative (fine for net amounts) |

No flags.

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS4626/ApplcblCorpDeterminationGrp/ThirdPrecYrAnnualAFSIGrp/TaxExemptEntSubjTxSect511Amt` | TX | 2023–2023 | 3 | 0.013% |  |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 |  |  |  | 3 |  |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T |  |  |  | \<1 |  |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25      | Median  | P75     | P99     |
|--------|---------|-----------|--------|------------|----------|---------|---------|---------|
| 990-T  | 3       | 100.0%    | 33.3%  | 66.7%      | -103,223 | -85,544 | -67,864 | -50,892 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2023 | 990T | x1 | FORT BEND HISTORY ASSOCIATION | -100369 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202402569339300605_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_07_TPY_EXM_ENT_SBJ_TX_SCT_511, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

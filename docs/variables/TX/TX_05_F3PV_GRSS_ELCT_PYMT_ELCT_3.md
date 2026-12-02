# TX_05_F3PV_GRSS_ELCT_PYMT_ELCT_3

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_05_F3PV_GRSS_ELCT_PYMT_ELCT_3

Gross elective pymt election amt

- Description: Gross elective pymt election amt (no local IRS schema
  declares this xpath)

- Table:

  [`TX-P05-T10-F3800-FRM-3468-PART-VCY`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p05-t10-f3800-frm-3468-part-vcy)
  (many)

- Part: Form 3800 - General Business Credit

- Location:

  `F990-T-IRS3800-PART-05`

- Type: numeric

- Scope: T – 990-T

- Database: F990T

- Forms: TX

1 / 1

xpaths observed / mapped

11

filings with a value

2024–2025

tax years observed

0

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values parse as numbers | 100.0% of values are numeric |
| ⓘ info | Sign convention | 0.0% of values are negative (fine for net amounts) |

No flags.

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS3800/GBCBreakdownCYAggrgtAmtGrp/Frm3468PartVCYAggrgtAmtGrp/GrossElectivePymtElectionAmt` | TX | 2024–2025 | 11 | 0.0194% | 63.6% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 |  |  |  |  | 4 | 7 |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T |  |  |  |  | \<1 | \<1 |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25    | Median | P75    | P99     |
|--------|---------|-----------|--------|------------|--------|--------|--------|---------|
| 990-T  | 11      | 100.0%    | 0.0%   | 0.0%       | 24,665 | 26,815 | 92,099 | 560,021 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2025 | 990T | x1 | RE-VOLV | 5111 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202611799339300101_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_05_F3PV_GRSS_ELCT_PYMT_ELCT_3, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

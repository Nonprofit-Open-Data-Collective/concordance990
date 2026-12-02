# TX_05_F8C_CRRYFRWR_GNRL_BS_CR_12

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_05_F8C_CRRYFRWR_GNRL_BS_CR_12

Carryforward general bus cr amt

- Description: Carryforward general bus cr amt (no local IRS schema
  declares this xpath)

- Table:

  [`TX-P05-T40-F3800-FRM-8882-CY-AGGRGT`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p05-t40-f3800-frm-8882-cy-aggrgt)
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

132

filings with a value

2024–2024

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
| x1 | `IRS3800/GBCBreakdownCYAggrgtAmtGrp/Frm8882CYAggrgtAmtGrp/CarryforwardGeneralBusCrAmt` | TX | 2024–2024 | 132 | 0.641% | 62.1% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 |  |  |  |  | 132 |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T |  |  |  |  | 1 |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25 | Median | P75 | P99    |
|--------|---------|-----------|--------|------------|-----|--------|-----|--------|
| 990-T  | 132     | 100.0%    | 98.5%  | 0.0%       | 0   | 0      | 0   | 67,379 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2024 | 990T | x1 | DANA-FARBER CANCER INSTITUTE INC | 35710 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202642259339300924_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_05_F8C_CRRYFRWR_GNRL_BS_CR_12, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

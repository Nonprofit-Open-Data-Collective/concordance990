# TX_05_F5CC_CRRYFRWR_GNRL_BS_CR_2

[Variable
pages](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md)
· IRS 990 Master Concordance

# TX_05_F5CC_CRRYFRWR_GNRL_BS_CR_2

Carryforward general bus cr amt

- Description: Carryforward general bus cr amt (no local IRS schema
  declares this xpath)

- Table:

  [`TX-P05-T60-F3800-FRM-5884-ACY-CFWD`](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990t.html#tx-p05-t60-f3800-frm-5884-acy-cfwd)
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

5

filings with a value

2024–2024

tax years observed

1

open flags

## Checks

### Value checks

| Result | Value check | Detail |
|----|----|----|
| ✓ pass | Values parse as numbers | 100.0% of values are numeric |
| ⓘ info | Sign convention | 0.0% of values are negative (fine for net amounts) |

### Flags

| Flag | Severity | Xpath | Detail | Review |
|----|----|----|----|----|
| `MANY_NOT_REPEATING` | ⓘ info | `IRS3800/Frm5884ACYCfwdAllwCrAggrgtGrp/CarryforwardGeneralBusCrAmt` | many-to-one table, but 60% of values sit in no repeating element | open |

## Xpaths

|  | Xpath (under /Return/ReturnData or /Return/ReturnHeader) | Form | Years | Filings | % filers | Repeats in |
|----|----|----|----|----|----|----|
| x1 | `IRS3800/Frm5884ACYCfwdAllwCrAggrgtGrp/CarryforwardGeneralBusCrAmt` | TX | 2024–2024 | 5 | 0.0243% | 40.0% |

**% filers**: percent of in-scope filers whose return has the xpath, in
its latest year. **Repeats in**: share of filings where the element
occurs more than once.

## Coverage by tax year

| Filings | ’20 | ’21 | ’22 | ’23 | ’24 | ’25 |
|----|----|----|----|----|----|----|
| x1 |  |  |  |  | 5 |  |
| Fill rate: % of all filings of the return type (largest xpath) |  |  |  |  |  |  |
| 990-T |  |  |  |  | \<1 |  |

Filings with a value, by xpath (rows, numbered as in the xpath table)
and tax year. A change of row from one year to the next is usually the
IRS renaming the element (most were renamed in 2013). Hover a cell for
the exact count.

## Values

| Return | Filings | % numeric | % zero | % negative | P25 | Median | P75 | P99   |
|--------|---------|-----------|--------|------------|-----|--------|-----|-------|
| 990-T  | 5       | 100.0%    | 36.4%  | 0.0%       | 0   | 31.50  | 785 | 5,469 |

Percentiles are the median over tax years of each year's percentile.

## Example filings

| Tax year | Return | Xpath | Organization | Value |  |
|----|----|----|----|----|----|
| 2024 | 990T | x1 | The Trustees of Columbia University in … | 0 | [XML](https://gt990datalake-rawdata.s3.amazonaws.com/EfileData/XmlFiles/202611289339300506_public.xml) |

Evidence: e-filed returns TY2020–2025, built 2026-09-23 from the ef2
DuckDB builds. Checks and flags are recomputed for the current
concordance; reviewer decisions come from `validation_log.csv`. Variable
TX_05_F5CC_CRRYFRWR_GNRL_BS_CR_2, report type *amount*. Source:
[concordance990](https://github.com/Nonprofit-Open-Data-Collective/concordance990).

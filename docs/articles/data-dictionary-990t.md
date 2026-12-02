# Data dictionary: Form 990-T

This dictionary documents every variable of the **990-T research
database**. The Form 990-T is the return an exempt organization files to
report unrelated business income. The database holds:

- the Form 990-T itself;
- its Schedule A, one per unrelated trade or business;
- the business tax forms filed with it;
- the return header shared with the 990.

It is generated from the concordance with `data_dictionary("F990T")`,
the variables of `concordance(form = "F990T")`. The Form 990 and 990-EZ
and the Form 990-PF have their own dictionaries
([990](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990.md),
[990-PF](https://nonprofit-open-data-collective.github.io/concordance990/articles/data-dictionary-990pf.md)).

[Printable version
(PDF)](https://nonprofit-open-data-collective.github.io/concordance990/print/data-dictionary-990t.pdf)
 one table on landscape letter pages, for printing or offline reading.

## Reading the dictionary

**Validation pages.** Click a variable name to open its [validation
page](https://nonprofit-open-data-collective.github.io/concordance990/variables/index.md).
It shows:

- the xpaths pooled into the variable and the years each was used;
- coverage and fill rate by tax year;
- value checks and flags;
- example filings with links to the XML.

From R, `dd("<name>", report = TRUE)` opens the same page.

**Names** follow `PP_NN_NAME`. `PP` is the form and `NN` is the part:

- `T9_` for the **Form 990-T**: the heading (items A-J) is part `00`,
  and Parts I-V are `01`-`05`.
- `TA_` for **Schedule A**, *Unrelated Business Taxable Income From an
  Unrelated Trade or Business*, Parts I-XI. An organization files one
  Schedule A for each unrelated trade or business it runs.
- `TX_` for the **forms filed with the 990-T** when they apply, such as
  depreciation (Form 4562), capital gains (Forms 8949 and 1120 or 1041
  Schedule D), the general business credit (Form 3800), fuel credits
  (Form 4136) and the alternative minimum tax. Each form has its own
  part number, ordered by how many filings carry it.
- `F9_00_` for the **return header**, shared with the 990 and 990-EZ:
  the same variables in all three databases.

The 990-T names are generated from the IRS element names: the element
name in upper case, with the parent group’s initials where two fields
would share a name. They are a first version and may be shortened or
regrouped.

**Tables.** The tables are of three kinds:

- **One row per filing:** *ONE* tables (`T00`).
- **One row per Schedule A copy:** every *MANY* table of Schedule A
  (`TA-...-T01`).
- **One row per repeated item:** an officer, a rental property, an asset
  depreciated, a credit claimed.

A table nested inside Schedule A, or inside a form filed more than once,
has a `PARENT_ID` column in the published tables. It is the row’s
Schedule A copy (or parent row), and it joins to that table’s
`TABLE_ID`.

**Type** is `numeric`, `text`, `checkbox` or `date`. Labels are the IRS
schema descriptions.

**Evidence.** The mapping was built from the 990-T filings TY2020-2025
(116,872 returns) and the IRS 990-T schemas 2020v1.0-2022v7.0. Xpaths of
later schema versions that no local schema declares, chiefly the 2023
redesign of Form 3800, are labelled from their element names and typed
from the values filed.

**% Reporting** is the percent of 990-T returns that carry the variable
in its latest year up to TY2024, the newest complete tax year. `<0.1%`
is under one filer in a thousand; blank means the variable is only filed
in TY2025.

## Contents

| Form | Filed with | Tables | Variables | Xpaths |
|:---|:---|---:|:---|:---|
| Return header (shared) | all returns | 2 | 70 | 144 |
| Form 990-T: Exempt Organization Business Income Tax Return | 990-T | 9 | 121 | 121 |
| Form 990-T Schedule A: Unrelated Business Taxable Income From an Unrelated Trade or Business | 990-T, one per unrelated trade or business | 18 | 141 | 141 |
| Forms Filed With the 990-T: Depreciation, Capital Gains, Credits and Minimum Tax | 990-T, when they apply | 126 | 2,601 | 2,601 |

## Return header (shared with the Form 990 and 990-EZ)

*Filed with: all returns. 70 variables.*

### Heading (items A-O)

`F9-P00-T00-HEADER`ONEone row per filing

[TABLE]

### Part II - Signature Block

`F9-P02-T00-SIGNATURE`ONEone row per filing

[TABLE]

## Form 990-T: Exempt Organization Business Income Tax Return

*Filed with: 990-T. 121 variables in 9 tables.*

### Heading (items A-J)

`T9-P00-T00-HEADER`ONEone row per filing

[TABLE]

`T9-P00-T01-HEADER-SPECIAL-CONDITION-DESC`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`T9_00_SPECIAL_CONDITION_DESC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_00_SPECIAL_CONDITION_DESC.md "Validation page") | Special condition description | F990-T-PART-00 | text | 990-T | \<0.1% |

### Part I - Total Unrelated Business Taxable Income

`T9-P01-T00-UBTI`ONEone row per filing

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`T9_01_TOTAL_UBTI_COMPUTED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_01_TOTAL_UBTI_COMPUTED.md "Validation page") | Total unrelated business tax income from all unrelated trade or business | F990-T-PART-01-LINE-01 | numeric | 990-T | 80.3% |
| [`T9_01_CHARITABLE_CNTRBTNS_DED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_01_CHARITABLE_CNTRBTNS_DED.md "Validation page") | Charitable contributions | F990-T-PART-01-LINE-04 | numeric | 990-T | 62.9% |
| [`T9_01_TOTAL_UBT_BFR_NOL_SPECIFIC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_01_TOTAL_UBT_BFR_NOL_SPECIFIC.md "Validation page") | Total unrelated business tax income before net operating losses | F990-T-PART-01-LINE-05 | numeric | 990-T | 52.5% |
| [`T9_01_NET_OPRTNG_LOSS_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_01_NET_OPRTNG_LOSS_DEDUCTION.md "Validation page") | Net operating loss deduction | F990-T-PART-01-LINE-06 | numeric | 990-T | 32.6% |
| [`T9_01_TOTAL_UBTI_BFR_SCTN_199_A`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_01_TOTAL_UBTI_BFR_SCTN_199_A.md "Validation page") | Total UBTI before specific deductions and section 199A deduction | F990-T-PART-01-LINE-07 | numeric | 990-T | 54.5% |
| [`T9_01_SPECIFIC_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_01_SPECIFIC_DEDUCTION.md "Validation page") | Specific deduction | F990-T-PART-01-LINE-08 | numeric | 990-T | 90.9% |
| [`T9_01_SECTION_199_A_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_01_SECTION_199_A_DEDUCTION.md "Validation page") | Section 199A deduction - Trusts | F990-T-PART-01-LINE-09 | numeric | 990-T | 0.6% |
| [`T9_01_TOTAL_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_01_TOTAL_DEDUCTION.md "Validation page") | Total deductions | F990-T-PART-01-LINE-10 | numeric | 990-T | 90.9% |
| [`T9_01_TOTAL_UBTI`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_01_TOTAL_UBTI.md "Validation page") | Unrelated business taxable income | F990-T-PART-01-LINE-11 | numeric | 990-T | 98.9% |

### Part II - Tax Computation

`T9-P02-T00-TAX-COMPUTATION`ONEone row per filing

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`T9_02_TAXABLE_CORPORATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_02_TAXABLE_CORPORATION.md "Validation page") | Organizations taxable as corporations | F990-T-PART-02-LINE-01 | numeric | 990-T | 93.5% |
| [`T9_02_FORM_1041_SCHEDULE_D_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_02_FORM_1041_SCHEDULE_D_X.md "Validation page") | Indicates computation from Sch D Form 1041 | F990-T-PART-02-LINE-02 | checkbox | 990-T | 1.5% |
| [`T9_02_TAXABLE_TRUST`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_02_TAXABLE_TRUST.md "Validation page") | Trusts taxable at trust rates | F990-T-PART-02-LINE-02 | numeric | 990-T | 18.3% |
| [`T9_02_TAX_RATE_SCHEDULE_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_02_TAX_RATE_SCHEDULE_X.md "Validation page") | Indicates computation from tax rate schedules | F990-T-PART-02-LINE-02 | checkbox | 990-T | 5.3% |
| [`T9_02_PROXY_TAX`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_02_PROXY_TAX.md "Validation page") | Proxy tax | F990-T-PART-02-LINE-03 | numeric | 990-T | \<0.1% |
| [`T9_02_OTHER_TAX`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_02_OTHER_TAX.md "Validation page") | Other tax amounts | F990-T-PART-02-LINE-04 | numeric | 990-T | 0.6% |
| [`T9_02_ALTERNATIVE_MINIMUM_TAX`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_02_ALTERNATIVE_MINIMUM_TAX.md "Validation page") | Alternative minimum tax | F990-T-PART-02-LINE-05 | numeric | 990-T | 1.5% |
| [`T9_02_NNCMPLNT_FCLTY_INCM_TAX`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_02_NNCMPLNT_FCLTY_INCM_TAX.md "Validation page") | Tax on noncompliant facility income | F990-T-PART-02-LINE-06 | numeric | 990-T | 0.4% |
| [`T9_02_TOTAL_TAX_COMPUTATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_02_TOTAL_TAX_COMPUTATION.md "Validation page") | Total tax computation | F990-T-PART-02-LINE-07 | numeric | 990-T | 86.9% |

### Part III - Tax and Payments

`T9-P03-T00-TAX-PAYMENTS`ONEone row per filing

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`T9_03_FOREIGN_TAX_CREDIT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_FOREIGN_TAX_CREDIT.md "Validation page") | Foreign tax credit amount | F990-T-PART-03-LINE-01A | numeric | 990-T | 9.1% |
| [`T9_03_OTHER_CREDITS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_OTHER_CREDITS.md "Validation page") | Other credits | F990-T-PART-03-LINE-01B | numeric | 990-T | 8.8% |
| [`T9_03_CY_GEN_BSNSS_CRDT_ALLOWED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_CY_GEN_BSNSS_CRDT_ALLOWED.md "Validation page") | General business credit | F990-T-PART-03-LINE-01C | numeric | 990-T | 11.4% |
| [`T9_03_CURRENT_YR_MNMM_TAX_CREDIT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_CURRENT_YR_MNMM_TAX_CREDIT.md "Validation page") | Credit for prior year minimum tax | F990-T-PART-03-LINE-01D | numeric | 990-T | 0.1% |
| [`T9_03_TOTAL_CREDITS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_TOTAL_CREDITS.md "Validation page") | Total credits | F990-T-PART-03-LINE-01E | numeric | 990-T | 11.9% |
| [`T9_03_TAX_LESS_CREDITS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_TAX_LESS_CREDITS.md "Validation page") | Tax less total credit. Subtract line 1e from Part II Line 7 | F990-T-PART-03-LINE-02 | numeric | 990-T | 86.6% |
| [`T9_03_FORM_4255_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_FORM_4255_X.md "Validation page") | 4255 Recapture of investment credit included | F990-T-PART-03-LINE-03 | checkbox | 990-T |  |
| [`T9_03_FORM_8697_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_FORM_8697_X.md "Validation page") | 8697 Interest due under the look-back method - completed long-term contracts included | F990-T-PART-03-LINE-03 | checkbox | 990-T |  |
| [`T9_03_OTHER_TAXES`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_OTHER_TAXES.md "Validation page") | Other taxes amount | F990-T-PART-03-LINE-03 | numeric | 990-T | 62.0% |
| [`T9_03_OTHER_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_OTHER_X.md "Validation page") | Tax from other sources included | F990-T-PART-03-LINE-03 | checkbox | 990-T |  |
| [`T9_03_SECTION_1294`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_SECTION_1294.md "Validation page") | Section 1294 (recapture tax) amount | F990-T-PART-03-LINE-04 | numeric | 990-T | \<0.1% |
| [`T9_03_SECTION_1294_INTEREST`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_SECTION_1294_INTEREST.md "Validation page") | Section 1294 (recapture tax) amount | F990-T-PART-03-LINE-04 | numeric | 990-T |  |
| [`T9_03_TOTAL_TAX`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_TOTAL_TAX.md "Validation page") | Total tax amount | F990-T-PART-03-LINE-04 | numeric | 990-T | 86.7% |
| [`T9_03_PAID_TAX_LIABILITY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_PAID_TAX_LIABILITY.md "Validation page") | Current year net 965 tax liability paid | F990-T-PART-03-LINE-05 | numeric | 990-T | 60.2% |
| [`T9_03_PRIOR_YEAR_OVRPYMNT_CREDIT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_PRIOR_YEAR_OVRPYMNT_CREDIT.md "Validation page") | Prior year overpayment credited to current year | F990-T-PART-03-LINE-06A | numeric | 990-T | 29.3% |
| [`T9_03_ESTIMATED_TAX_PAYMENTS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_ESTIMATED_TAX_PAYMENTS.md "Validation page") | Estimated tax payments | F990-T-PART-03-LINE-06B | numeric | 990-T | 21.1% |
| [`T9_03_SECTION_643_G_ELECTION_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_SECTION_643_G_ELECTION_X.md "Validation page") | Section 643(g) election applies | F990-T-PART-03-LINE-06B | checkbox | 990-T | \<0.1% |
| [`T9_03_EXTSN_RQST_INCOME_TAX_PAID`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_EXTSN_RQST_INCOME_TAX_PAID.md "Validation page") | Tax deposited with extension | F990-T-PART-03-LINE-06C | numeric | 990-T | 11.9% |
| [`T9_03_FRGN_TX_PD_WTHHLD_AT_SRCE`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_FRGN_TX_PD_WTHHLD_AT_SRCE.md "Validation page") | Tax paid or withheld at source - foreign | F990-T-PART-03-LINE-06D | numeric | 990-T | 8.5% |
| [`T9_03_BACKUP_WITHHOLDING`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_BACKUP_WITHHOLDING.md "Validation page") | Backup withholding amount | F990-T-PART-03-LINE-06E | numeric | 990-T | 9.1% |
| [`T9_03_SMLL_EMPL_HP_TX_EXMPT_CRDT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_SMLL_EMPL_HP_TX_EXMPT_CRDT.md "Validation page") | Credit for small employer health insurance premiums | F990-T-PART-03-LINE-06F | numeric | 990-T | 0.1% |
| [`T9_03_CREDITS_ADJ_PYMNT_OTHER_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_CREDITS_ADJ_PYMNT_OTHER_X.md "Validation page") | Other credits, adjustments, and payments checkbox | F990-T-PART-03-LINE-06G | checkbox | 990-T |  |
| [`T9_03_FORM_2439_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_FORM_2439_X.md "Validation page") | Credit from Form 2439 checkbox | F990-T-PART-03-LINE-06G | checkbox | 990-T |  |
| [`T9_03_FORM_4136_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_FORM_4136_X.md "Validation page") | Credit from Form 4136 checkbox | F990-T-PART-03-LINE-06G | checkbox | 990-T |  |
| [`T9_03_TTL_OTHR_CRDTS_ADJ_PAYMENT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_TTL_OTHR_CRDTS_ADJ_PAYMENT.md "Validation page") | Total other credits, adjustments, payments | F990-T-PART-03-LINE-06G | numeric | 990-T |  |
| [`T9_03_TOTAL_PAYMENTS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_TOTAL_PAYMENTS.md "Validation page") | Total payments | F990-T-PART-03-LINE-07 | numeric | 990-T | 41.9% |
| [`T9_03_ES_PENALTY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_ES_PENALTY.md "Validation page") | Estimated tax penalty | F990-T-PART-03-LINE-08 | numeric | 990-T | 12.9% |
| [`T9_03_FORM_2220_ATTACHED_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_FORM_2220_ATTACHED_X.md "Validation page") | Form 2220 attached | F990-T-PART-03-LINE-08 | checkbox | 990-T | 9.0% |
| [`T9_03_BALANCE_DUE`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_BALANCE_DUE.md "Validation page") | Amount owed | F990-T-PART-03-LINE-09 | numeric | 990-T | 18.5% |
| [`T9_03_OVERPAYMENT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_OVERPAYMENT.md "Validation page") | Amount overpaid | F990-T-PART-03-LINE-10 | numeric | 990-T | 29.6% |
| [`T9_03_APPLIED_TO_ES_TAX`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_APPLIED_TO_ES_TAX.md "Validation page") | Overpayment credited to estimated tax | F990-T-PART-03-LINE-11 | numeric | 990-T | 24.9% |
| [`T9_03_REFUND`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_03_REFUND.md "Validation page") | Overpayment refunded | F990-T-PART-03-LINE-11 | numeric | 990-T | 24.3% |

### Part IV - Statements Regarding Certain Activities and Other Information

`T9-P04-T00-STATEMENTS`ONEone row per filing

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`T9_04_FOREIGN_ACCNTS_QUESTION_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_04_FOREIGN_ACCNTS_QUESTION_X.md "Validation page") | Interest or a signature or other authority over a bank, securities, or other financial account in a foreign country? | F990-T-PART-04-LINE-01 | checkbox | 990-T | 98.0% |
| [`T9_04_FOREIGN_TRUST_QUESTION_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_04_FOREIGN_TRUST_QUESTION_X.md "Validation page") | Receive distribution from, or grantor of, or transferor to a foreign trust? | F990-T-PART-04-LINE-02 | checkbox | 990-T | 97.9% |
| [`T9_04_TAX_EXEMPT_INTEREST`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_04_TAX_EXEMPT_INTEREST.md "Validation page") | Tax exempt interest received or accrued during the tax year | F990-T-PART-04-LINE-03 | numeric | 990-T | 17.1% |
| [`T9_04_AVLBL_PR_2018_NL_CARRYOVER`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_04_AVLBL_PR_2018_NL_CARRYOVER.md "Validation page") | Available pre-2018 NOL carryovers | F990-T-PART-04-LINE-04 | numeric | 990-T | 23.0% |
| [`T9_04_CHANGE_METHOD_ACCOUNTING_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_04_CHANGE_METHOD_ACCOUNTING_X.md "Validation page") | Change method of accounting? | F990-T-PART-04-LINE-06A | checkbox | 990-T |  |
| [`T9_04_PROV_CHNG_MTHD_ACCT_DESC_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_04_PROV_CHNG_MTHD_ACCT_DESC_X.md "Validation page") | Method of accounting change on Form 990 series or Form 1128? | F990-T-PART-04-LINE-06B | checkbox | 990-T |  |

`T9-P04-T01-STATEMENTS-POST-2017-NOL-CARRYOVER`MANYone row per repeated
item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`T9_04_AVLBL_PST_2017_NL_CRRYVR`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_04_AVLBL_PST_2017_NL_CRRYVR.md "Validation page") | Available post-2017 NOL carryover | F990-T-PART-04-LINE-05 | numeric | 990-T | 44.3% |
| [`T9_04_PRINCIPAL_BSNSS_ACTVTY_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_04_PRINCIPAL_BSNSS_ACTVTY_CD.md "Validation page") | Activity code | F990-T-PART-04-LINE-05 | text | 990-T | 44.3% |

`T9-P04-T02-STATEMENTS-FOREIGN-COUNTRY-CD`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`T9_04_FOREIGN_COUNTRY_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_04_FOREIGN_COUNTRY_CD.md "Validation page") | Name of foreign country | F990-T-PART-04-LINE-01 | text | 990-T | 2.3% |

### Part V - Supplemental Information

`T9-P05-T01-SUPPLEMENTAL-INFO-ITMZD`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`T9_05_EXPLANATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_05_EXPLANATION.md "Validation page") | Amount | F990-T-PART-05 | numeric | 990-T | 3.0% |
| [`T9_05_EXPLANATION_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_05_EXPLANATION_TXT.md "Validation page") | Explanation | F990-T-PART-05 | text | 990-T | 5.5% |
| [`T9_05_LINE_NUM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_05_LINE_NUM.md "Validation page") | Form line number | F990-T-PART-05 | text | 990-T | 5.5% |
| [`T9_05_PART_NUM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/T9/T9_05_PART_NUM.md "Validation page") | Part number | F990-T-PART-05 | text | 990-T | 5.5% |

## Form 990-T Schedule A: Unrelated Business Taxable Income From an Unrelated Trade or Business

*Filed with: 990-T, one per unrelated trade or business. 141 variables
in 18 tables.*

### Heading (items A-D)

`TA-P00-T01-HEADER`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_00_PRINCIPAL_BSNSS_ACTVTY_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_00_PRINCIPAL_BSNSS_ACTVTY_CD.md "Validation page") | Unrelated Business Activity Code | F990-T-SCHED-A-PART-00 | text | 990-T | 87.6% |
| [`TA_00_SEQUENCE_REFERENCE_NUM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_00_SEQUENCE_REFERENCE_NUM.md "Validation page") | Schedule A reference number for this instance | F990-T-SCHED-A-PART-00 | numeric | 990-T | 87.6% |
| [`TA_00_SEQUENCE_TOTAL_NUM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_00_SEQUENCE_TOTAL_NUM.md "Validation page") | Total number of Schedule A's included | F990-T-SCHED-A-PART-00 | numeric | 990-T | 87.6% |
| [`TA_00_TRADE_OR_BUSINESS_DESC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_00_TRADE_OR_BUSINESS_DESC.md "Validation page") | Unrelated tax or business description | F990-T-SCHED-A-PART-00 | text | 990-T | 87.6% |

### Part I - Unrelated Trade or Business Income

`TA-P01-T01-TRADE-BUSINESS-INCOME`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_01_GROSS_RECEIPTS_OR_SALES`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_GROSS_RECEIPTS_OR_SALES.md "Validation page") | Gross receipts or sales | F990-T-SCHED-A-PART-01-LINE-01A | numeric | 990-T | 26.6% |
| [`TA_01_RETURNS_AND_ALLOWANCES`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_RETURNS_AND_ALLOWANCES.md "Validation page") | Gross receipts or sales not reported on line 1a | F990-T-SCHED-A-PART-01-LINE-01B | numeric | 990-T | 6.9% |
| [`TA_01_NET_GROSS_RECEIPTS_SALES`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_NET_GROSS_RECEIPTS_SALES.md "Validation page") | Balance | F990-T-SCHED-A-PART-01-LINE-01C | numeric | 990-T | 26.7% |
| [`TA_01_GROSS_PROFIT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_GROSS_PROFIT.md "Validation page") | Gross profit | F990-T-SCHED-A-PART-01-LINE-03 | numeric | 990-T | 27.5% |
| [`TA_01_CAPITAL_GAIN_NET_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_CAPITAL_GAIN_NET_INCOME.md "Validation page") | Capital gain net income | F990-T-SCHED-A-PART-01-LINE-04A | numeric | 990-T | 17.6% |
| [`TA_01_TOTAL_ORDINARY_GAIN_LOSS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_TOTAL_ORDINARY_GAIN_LOSS.md "Validation page") | Net gain or loss from Form 4797 (attach Form 4797) | F990-T-SCHED-A-PART-01-LINE-04B | numeric | 990-T | 10.0% |
| [`TA_01_CAPITAL_LOSS_LIMITATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_CAPITAL_LOSS_LIMITATION.md "Validation page") | Capital loss deduction for trust | F990-T-SCHED-A-PART-01-LINE-04C | numeric | 990-T | 0.4% |
| [`TA_01_TOTAL_PRTSHP_S_CORP_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_TOTAL_PRTSHP_S_CORP_INCOME.md "Validation page") | Income or loss from a partnership or S corp | F990-T-SCHED-A-PART-01-LINE-05 | numeric | 990-T | 29.1% |
| [`TA_01_NET_RENT_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_NET_RENT_INCOME.md "Validation page") | Rent income | F990-T-SCHED-A-PART-01-LINE-06 | numeric | 990-T | 14.1% |
| [`TA_01_NET_UNRLTD_DEBT_FINCD_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_NET_UNRLTD_DEBT_FINCD_INCM.md "Validation page") | Unrelated debt-financed income | F990-T-SCHED-A-PART-01-LINE-07 | numeric | 990-T | 14.4% |
| [`TA_01_NT_CTR_ORG_INT_ANN_RYL_RNT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_NT_CTR_ORG_INT_ANN_RYL_RNT.md "Validation page") | Interest, annuities, royalties, and rents from a controlled organization | F990-T-SCHED-A-PART-01-LINE-08 | numeric | 990-T | 6.6% |
| [`TA_01_NET_INVESTMENT_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_NET_INVESTMENT_INCOME.md "Validation page") | Investment income Section 501(c)(7), (9) or (17) organization | F990-T-SCHED-A-PART-01-LINE-09 | numeric | 990-T | 7.5% |
| [`TA_01_NET_EXPLTD_ACTIVITY_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_NET_EXPLTD_ACTIVITY_INCOME.md "Validation page") | Exploited exempt activity income | F990-T-SCHED-A-PART-01-LINE-10 | numeric | 990-T | 9.3% |
| [`TA_01_NET_ADVERTISING_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_NET_ADVERTISING_INCOME.md "Validation page") | Advertising income | F990-T-SCHED-A-PART-01-LINE-11 | numeric | 990-T | 13.3% |
| [`TA_01_OTHER_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_OTHER_INCOME.md "Validation page") | Other income | F990-T-SCHED-A-PART-01-LINE-12 | numeric | 990-T | 19.1% |
| [`TA_01_TOT_NET_UNRLT_TRD_BUS_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_TOT_NET_UNRLT_TRD_BUS_INCM.md "Validation page") | Total - Net Unrelated Trade or Business Income | F990-T-SCHED-A-PART-01-LINE-13 | numeric | 990-T | 87.6% |
| [`TA_01_TOT_UNRLT_TRD_BUS_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_TOT_UNRLT_TRD_BUS_INCM.md "Validation page") | Total - Unrelated Trade or Business Income | F990-T-SCHED-A-PART-01-LINE-13 | numeric | 990-T | 87.6% |
| [`TA_01_TT_UNRLT_TRD_BS_INCM_EXPNS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_01_TT_UNRLT_TRD_BS_INCM_EXPNS.md "Validation page") | Total - Unrelated Trade or Business Income expense | F990-T-SCHED-A-PART-01-LINE-13 | numeric | 990-T | 87.6% |

### Part II - Deductions Not Taken Elsewhere

`TA-P02-T01-DEDUCTIONS`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_02_SALARIES_AND_WAGES`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_SALARIES_AND_WAGES.md "Validation page") | Salaries and wages | F990-T-SCHED-A-PART-02-LINE-02 | numeric | 990-T | 21.7% |
| [`TA_02_REPAIRS_AND_MAINTENANCE`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_REPAIRS_AND_MAINTENANCE.md "Validation page") | Repairs and maintenance | F990-T-SCHED-A-PART-02-LINE-03 | numeric | 990-T | 12.9% |
| [`TA_02_BAD_DEBT_EXPENSE`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_BAD_DEBT_EXPENSE.md "Validation page") | Bad debts | F990-T-SCHED-A-PART-02-LINE-04 | numeric | 990-T | 6.3% |
| [`TA_02_INTEREST_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_INTEREST_DEDUCTION.md "Validation page") | Interest Deduction | F990-T-SCHED-A-PART-02-LINE-05 | numeric | 990-T | 9.8% |
| [`TA_02_TAXES_AND_LICENSES`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_TAXES_AND_LICENSES.md "Validation page") | Taxes and licenses | F990-T-SCHED-A-PART-02-LINE-06 | numeric | 990-T | 24.7% |
| [`TA_02_TOTAL_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_TOTAL_DEPRECIATION.md "Validation page") | Depreciation | F990-T-SCHED-A-PART-02-LINE-07 | numeric | 990-T | 17.9% |
| [`TA_02_DEPRECIATION_CLM_ELSEWHERE`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_DEPRECIATION_CLM_ELSEWHERE.md "Validation page") | Depreciation claimed in Part III and elsewhere | F990-T-SCHED-A-PART-02-LINE-08A | numeric | 990-T | 10.0% |
| [`TA_02_DEPRECIATION_NET`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_DEPRECIATION_NET.md "Validation page") | Net depreciation | F990-T-SCHED-A-PART-02-LINE-08B | numeric | 990-T | 16.6% |
| [`TA_02_DEPLETION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_DEPLETION.md "Validation page") | Depletion | F990-T-SCHED-A-PART-02-LINE-09 | numeric | 990-T | 7.2% |
| [`TA_02_DEFERRED_COMPENSATION_PLAN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_DEFERRED_COMPENSATION_PLAN.md "Validation page") | Contributions to deferred compensation plans | F990-T-SCHED-A-PART-02-LINE-10 | numeric | 990-T | 6.7% |
| [`TA_02_EMPLOYEE_BENEFIT_PROGRAM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_EMPLOYEE_BENEFIT_PROGRAM.md "Validation page") | Employee benefit programs | F990-T-SCHED-A-PART-02-LINE-11 | numeric | 990-T | 12.3% |
| [`TA_02_OTHER_DEDUCTIONS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_OTHER_DEDUCTIONS.md "Validation page") | Other deductions | F990-T-SCHED-A-PART-02-LINE-14 | numeric | 990-T | 39.8% |
| [`TA_02_TOTAL_DEDUCTIONS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_TOTAL_DEDUCTIONS.md "Validation page") | Total deductions | F990-T-SCHED-A-PART-02-LINE-15 | numeric | 990-T | 68.5% |
| [`TA_02_UBI_BEFORE_NOL_DED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_UBI_BEFORE_NOL_DED.md "Validation page") | Unrelated business income before NOL deduction | F990-T-SCHED-A-PART-02-LINE-16 | numeric | 990-T | 81.0% |
| [`TA_02_NET_OPRTNG_LOSS_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_NET_OPRTNG_LOSS_DEDUCTION.md "Validation page") | Net operating loss deduction | F990-T-SCHED-A-PART-02-LINE-17 | numeric | 990-T | 56.3% |
| [`TA_02_UNRELATED_BSNSS_TAXBL_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_02_UNRELATED_BSNSS_TAXBL_INCM.md "Validation page") | Unrelated business taxable income | F990-T-SCHED-A-PART-02-LINE-18 | numeric | 990-T | 74.5% |

### Part III - Cost of Goods Sold

`TA-P03-T01-COST-GOODS-SOLD`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_03_INVENTORY_VLTN_METHOD_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_03_INVENTORY_VLTN_METHOD_CD.md "Validation page") | Method of Valuation | F990-T-SCHED-A-PART-03 | text | 990-T | 3.5% |
| [`TA_03_OTH_INVNTRY_VLTN_METHOD_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_03_OTH_INVNTRY_VLTN_METHOD_CD.md "Validation page") | Other Method of Valuation | F990-T-SCHED-A-PART-03 | text | 990-T | 1.3% |
| [`TA_03_BEGINNING_YEAR_INVENTORY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_03_BEGINNING_YEAR_INVENTORY.md "Validation page") | Inventory - Beginning of Year | F990-T-SCHED-A-PART-03-LINE-01 | numeric | 990-T | 14.2% |
| [`TA_03_PURCHASES`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_03_PURCHASES.md "Validation page") | Purchases | F990-T-SCHED-A-PART-03-LINE-02 | numeric | 990-T | 16.8% |
| [`TA_03_COST_OF_LABOR`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_03_COST_OF_LABOR.md "Validation page") | Cost of labor | F990-T-SCHED-A-PART-03-LINE-03 | numeric | 990-T | 12.7% |
| [`TA_03_ADDITIONAL_SCTN_263_COSTS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_03_ADDITIONAL_SCTN_263_COSTS.md "Validation page") | Additional section 263A costs | F990-T-SCHED-A-PART-03-LINE-04 | numeric | 990-T | 6.3% |
| [`TA_03_OTHER_COSTS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_03_OTHER_COSTS.md "Validation page") | Other costs | F990-T-SCHED-A-PART-03-LINE-05 | numeric | 990-T | 13.6% |
| [`TA_03_TOTAL_COST_GOODS_SOLD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_03_TOTAL_COST_GOODS_SOLD.md "Validation page") | Total cost of goods sold | F990-T-SCHED-A-PART-03-LINE-06 | numeric | 990-T | 18.8% |
| [`TA_03_END_OF_YEAR_INVENTORY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_03_END_OF_YEAR_INVENTORY.md "Validation page") | Inventory - End of Year | F990-T-SCHED-A-PART-03-LINE-07 | numeric | 990-T | 14.1% |
| [`TA_03_COST_OF_GOODS_SOLD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_03_COST_OF_GOODS_SOLD.md "Validation page") | Net cost of goods sold | F990-T-SCHED-A-PART-03-LINE-08 | numeric | 990-T | 18.8% |
| [`TA_03_SECTION_263_RULES_APPLY_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_03_SECTION_263_RULES_APPLY_X.md "Validation page") | Rules of Section 263A apply? | F990-T-SCHED-A-PART-03-LINE-09 | checkbox | 990-T | 14.3% |

### Part IV - Rent Income (From Real Property and Personal Property Leased With Real Property)

`TA-P04-T01-RENT-INCOME`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_04_TOTAL_RENT_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_TOTAL_RENT_INCOME.md "Validation page") | Total from rent income | F990-T-SCHED-A-PART-04-LINE-03 | numeric | 990-T | 57.2% |
| [`TA_04_TOTAL_RENT_DEDUCTIONS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_TOTAL_RENT_DEDUCTIONS.md "Validation page") | Total from rent deductions | F990-T-SCHED-A-PART-04-LINE-05 | numeric | 990-T | 56.0% |

`TA-P04-T02-RENT-INCOME-PROPERTY`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_04_ADDRESS_LINE_2_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_ADDRESS_LINE_2_TXT.md "Validation page") | Address line 2 | F990-T-SCHED-A-PART-04 | text | 990-T | 0.2% |
| [`TA_04_COUNTRY_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_COUNTRY_CD.md "Validation page") | Country | F990-T-SCHED-A-PART-04 | text | 990-T | \<0.1% |
| [`TA_04_FA_ADDRESS_LINE_1_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_FA_ADDRESS_LINE_1_TXT.md "Validation page") | Address line 1 | F990-T-SCHED-A-PART-04 | text | 990-T | \<0.1% |
| [`TA_04_FA_CITY_NM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_FA_CITY_NM.md "Validation page") | City | F990-T-SCHED-A-PART-04 | text | 990-T | \<0.1% |
| [`TA_04_FOREIGN_POSTAL_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_FOREIGN_POSTAL_CD.md "Validation page") | Postal code | F990-T-SCHED-A-PART-04 | text | 990-T | \<0.1% |
| [`TA_04_PROVINCE_OR_STATE_NM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_PROVINCE_OR_STATE_NM.md "Validation page") | Province or state | F990-T-SCHED-A-PART-04 | text | 990-T | \<0.1% |
| [`TA_04_STATE_ABBREVIATION_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_STATE_ABBREVIATION_CD.md "Validation page") | State | F990-T-SCHED-A-PART-04 | text | 990-T | 10.4% |
| [`TA_04_UA_ADDRESS_LINE_1_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_UA_ADDRESS_LINE_1_TXT.md "Validation page") | Address line 1 | F990-T-SCHED-A-PART-04 | text | 990-T | 10.4% |
| [`TA_04_UA_CITY_NM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_UA_CITY_NM.md "Validation page") | City | F990-T-SCHED-A-PART-04 | text | 990-T | 10.4% |
| [`TA_04_ZIP_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_ZIP_CD.md "Validation page") | ZIP code | F990-T-SCHED-A-PART-04 | text | 990-T | 10.4% |
| [`TA_04_DUAL_USE_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_DUAL_USE_X.md "Validation page") | Dual use indicator | F990-T-SCHED-A-PART-04-LINE-01A | checkbox | 990-T | 1.1% |
| [`TA_04_RENT_PERSONAL_PROPERTY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_RENT_PERSONAL_PROPERTY.md "Validation page") | Rent from personal property | F990-T-SCHED-A-PART-04-LINE-02A | numeric | 990-T | 6.4% |
| [`TA_04_RENT_REAL_PRSNL_PROPERTY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_RENT_REAL_PRSNL_PROPERTY.md "Validation page") | Rent from real and personal property | F990-T-SCHED-A-PART-04-LINE-02B | numeric | 990-T | 8.4% |
| [`TA_04_TOTAL_RENTS_BY_PROPERTY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_TOTAL_RENTS_BY_PROPERTY.md "Validation page") | Total rents by property | F990-T-SCHED-A-PART-04-LINE-02C | numeric | 990-T | 10.4% |
| [`TA_04_DEDUCTIONS_CNNCTD_RNT_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_04_DEDUCTIONS_CNNCTD_RNT_INCM.md "Validation page") | Deductions directly connected to rent income | F990-T-SCHED-A-PART-04-LINE-04 | numeric | 990-T | 8.8% |

### Part V - Unrelated Debt-Financed Income

`TA-P05-T01-DEBT-FINANCED-INCOME`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_05_TOTAL_GRSS_DEBT_FNNCD_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_TOTAL_GRSS_DEBT_FNNCD_INCM.md "Validation page") | Total gross income | F990-T-SCHED-A-PART-05-LINE-08 | numeric | 990-T | 55.4% |
| [`TA_05_TOTAL_ALLOCABLE_DEDUCTIONS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_TOTAL_ALLOCABLE_DEDUCTIONS.md "Validation page") | Total allocable deductions | F990-T-SCHED-A-PART-05-LINE-10 | numeric | 990-T | 55.3% |
| [`TA_05_TOTAL_DVDNDS_RECEIVED_DED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_TOTAL_DVDNDS_RECEIVED_DED.md "Validation page") | Total dividends-received deductions | F990-T-SCHED-A-PART-05-LINE-11 | numeric | 990-T | 52.0% |

`TA-P05-T02-DEBT-FINANCED-INCOME-UNRELATED-PROP`MANYone row per repeated
item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_05_COUNTRY_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_COUNTRY_CD.md "Validation page") | Country | F990-T-SCHED-A-PART-05 | text | 990-T | \<0.1% |
| [`TA_05_FA_ADDRESS_LINE_1_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_FA_ADDRESS_LINE_1_TXT.md "Validation page") | Address line 1 | F990-T-SCHED-A-PART-05 | text | 990-T | \<0.1% |
| [`TA_05_FA_ADDRESS_LINE_2_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_FA_ADDRESS_LINE_2_TXT.md "Validation page") | Address line 2 | F990-T-SCHED-A-PART-05 | text | 990-T |  |
| [`TA_05_FA_CITY_NM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_FA_CITY_NM.md "Validation page") | City | F990-T-SCHED-A-PART-05 | text | 990-T | \<0.1% |
| [`TA_05_FOREIGN_POSTAL_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_FOREIGN_POSTAL_CD.md "Validation page") | Postal code | F990-T-SCHED-A-PART-05 | text | 990-T | \<0.1% |
| [`TA_05_PROVINCE_OR_STATE_NM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_PROVINCE_OR_STATE_NM.md "Validation page") | Province or state | F990-T-SCHED-A-PART-05 | text | 990-T | \<0.1% |
| [`TA_05_STATE_ABBREVIATION_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_STATE_ABBREVIATION_CD.md "Validation page") | State | F990-T-SCHED-A-PART-05 | text | 990-T | 6.4% |
| [`TA_05_UA_ADDRESS_LINE_1_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_UA_ADDRESS_LINE_1_TXT.md "Validation page") | Address line 1 | F990-T-SCHED-A-PART-05 | text | 990-T | 6.4% |
| [`TA_05_UA_ADDRESS_LINE_2_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_UA_ADDRESS_LINE_2_TXT.md "Validation page") | Address line 2 | F990-T-SCHED-A-PART-05 | text | 990-T | \<0.1% |
| [`TA_05_UA_CITY_NM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_UA_CITY_NM.md "Validation page") | City | F990-T-SCHED-A-PART-05 | text | 990-T | 6.4% |
| [`TA_05_ZIP_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_ZIP_CD.md "Validation page") | ZIP code | F990-T-SCHED-A-PART-05 | text | 990-T | 6.4% |
| [`TA_05_DUAL_USE_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_DUAL_USE_X.md "Validation page") | Dual use indicator | F990-T-SCHED-A-PART-05-LINE-01A | checkbox | 990-T | 1.2% |
| [`TA_05_PROPERTY_DESC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_PROPERTY_DESC.md "Validation page") | Debt-Financed Property description - Other than Address | F990-T-SCHED-A-PART-05-LINE-01A | text | 990-T | 2.5% |
| [`TA_05_GROSS_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_GROSS_INCOME.md "Validation page") | Gross income from or allocable to debt-financed property | F990-T-SCHED-A-PART-05-LINE-02 | numeric | 990-T | 8.8% |
| [`TA_05_STRAIGHT_LINE_DPRCTN_DED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_STRAIGHT_LINE_DPRCTN_DED.md "Validation page") | Straight line depreciation | F990-T-SCHED-A-PART-05-LINE-03A | numeric | 990-T | 7.8% |
| [`TA_05_OTHER_DEBT_FNNCD_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_OTHER_DEBT_FNNCD_DEDUCTION.md "Validation page") | Other deductions | F990-T-SCHED-A-PART-05-LINE-03B | numeric | 990-T | 8.6% |
| [`TA_05_TOTAL_DEBT_FNNCD_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_TOTAL_DEBT_FNNCD_DEDUCTION.md "Validation page") | Total deductions | F990-T-SCHED-A-PART-05-LINE-03C | numeric | 990-T | 7.2% |
| [`TA_05_AVERAGE_ACQUISITION_DEBT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_AVERAGE_ACQUISITION_DEBT.md "Validation page") | Amount of average acquisition debt on or allocable to debt-financed property | F990-T-SCHED-A-PART-05-LINE-04 | numeric | 990-T | 8.1% |
| [`TA_05_AVERAGE_ADJUSTED_BASIS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_AVERAGE_ADJUSTED_BASIS.md "Validation page") | Average adjusted basis of or allocable to debt-financed property | F990-T-SCHED-A-PART-05-LINE-05 | numeric | 990-T | 8.0% |
| [`TA_05_AVERAGE_ACQSTN_ADJ_BSS_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_AVERAGE_ACQSTN_ADJ_BSS_PCT.md "Validation page") | Divide line 4 by line 5 | F990-T-SCHED-A-PART-05-LINE-06 | numeric | 990-T | 8.8% |
| [`TA_05_GROSS_INCOME_REPORTABLE`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_GROSS_INCOME_REPORTABLE.md "Validation page") | Gross income reportable | F990-T-SCHED-A-PART-05-LINE-07 | numeric | 990-T | 8.7% |
| [`TA_05_ALLOCABLE_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_05_ALLOCABLE_DEDUCTION.md "Validation page") | Allocable deductions | F990-T-SCHED-A-PART-05-LINE-09 | numeric | 990-T | 8.5% |

### Part VI - Interest, Annuities, Royalties, and Rents From Controlled Organizations

`TA-P06-T01-CONTROLLED-ORG-INCOME`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_06_TOTAL_CTRL_ORG_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_06_TOTAL_CTRL_ORG_DEDUCTION.md "Validation page") | Total deductions directly connected with orgs gross income | F990-T-SCHED-A-PART-06 | numeric | 990-T | 52.3% |
| [`TA_06_TTL_CTR_ORG_PYMT_GRSS_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_06_TTL_CTR_ORG_PYMT_GRSS_INCM.md "Validation page") | Total payments included in controlling orgs gross income | F990-T-SCHED-A-PART-06 | numeric | 990-T | 52.4% |

`TA-P06-T02-CONTROLLED-ORG-INCOME-INT-ANNTS-RYLTS-RENT`MANYone row per
repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_06_BUSINESS_NAME_LINE_1_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_06_BUSINESS_NAME_LINE_1_TXT.md "Validation page") | Business name line 1 | F990-T-SCHED-A-PART-06 | text | 990-T | 1.1% |
| [`TA_06_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_06_EIN.md "Validation page") | Employer identification number | F990-T-SCHED-A-PART-06 | text | 990-T | 1.0% |
| [`TA_06_EXMPT_CTRL_ORG_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_06_EXMPT_CTRL_ORG_DEDUCTION.md "Validation page") | Deductions for specified payments included in gross - exempt controlled organization | F990-T-SCHED-A-PART-06 | numeric | 990-T | 0.7% |
| [`TA_06_EXMP_CTRL_ORG_NT_UNRL_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_06_EXMP_CTRL_ORG_NT_UNRL_INCM.md "Validation page") | Net unrelated income/loss - exempt controlled organization | F990-T-SCHED-A-PART-06 | numeric | 990-T | 0.7% |
| [`TA_06_EXMP_CTRL_ORG_TT_SPCF_PYMT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_06_EXMP_CTRL_ORG_TT_SPCF_PYMT.md "Validation page") | Total specified payments made - exempt controlled organization | F990-T-SCHED-A-PART-06 | numeric | 990-T | 0.7% |
| [`TA_06_EXMP_CTR_ORG_PYM_GRSS_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_06_EXMP_CTR_ORG_PYM_GRSS_INCM.md "Validation page") | Specified payments included in gross - exempt controlled organization | F990-T-SCHED-A-PART-06 | numeric | 990-T | 1.0% |
| [`TA_06_NNXMPT_CTRL_ORG_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_06_NNXMPT_CTRL_ORG_DEDUCTION.md "Validation page") | Deductions for specified payments included in gross - exempt controlled organization | F990-T-SCHED-A-PART-06 | numeric | 990-T | 0.7% |
| [`TA_06_NNXMPT_CTRL_ORG_TXBL_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_06_NNXMPT_CTRL_ORG_TXBL_INCM.md "Validation page") | Taxable income - nonexempt controlled organization | F990-T-SCHED-A-PART-06 | numeric | 990-T | 0.6% |
| [`TA_06_NNXM_CTRL_ORG_NT_UNRL_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_06_NNXM_CTRL_ORG_NT_UNRL_INCM.md "Validation page") | Net unrelated income/loss - nonexempt controlled organization | F990-T-SCHED-A-PART-06 | numeric | 990-T | 0.6% |
| [`TA_06_NNXM_CTRL_ORG_TT_SPCF_PYMT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_06_NNXM_CTRL_ORG_TT_SPCF_PYMT.md "Validation page") | Total specified payments made - nonexempt controlled organization | F990-T-SCHED-A-PART-06 | numeric | 990-T | 0.7% |
| [`TA_06_NNXM_CTR_ORG_PYM_GRSS_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_06_NNXM_CTR_ORG_PYM_GRSS_INCM.md "Validation page") | Specified payments included in gross - nonexempt controlled organization | F990-T-SCHED-A-PART-06 | numeric | 990-T | 1.0% |

### Part VII - Investment Income of a Section 501(c)(7), (9), or (17) Organization

`TA-P07-T01-INVEST-INCOME-501C7-9-17`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_07_TOTAL_DEDUCTION_SET_ASIDES`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_07_TOTAL_DEDUCTION_SET_ASIDES.md "Validation page") | Total deductions and set-asides | F990-T-SCHED-A-PART-07 | numeric | 990-T | 52.2% |
| [`TA_07_TOTAL_INVESTMENT_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_07_TOTAL_INVESTMENT_INCOME.md "Validation page") | Total investment income | F990-T-SCHED-A-PART-07 | numeric | 990-T | 52.2% |

`TA-P07-T02-INVEST-INCOME-501C7-9-17-INVESTMENT-INCM-SECT`MANYone row
per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_07_DEDUCTION_SET_ASIDES`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_07_DEDUCTION_SET_ASIDES.md "Validation page") | Deductions and set-asides | F990-T-SCHED-A-PART-07 | numeric | 990-T | 1.6% |
| [`TA_07_INCOME_TYPE_DESC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_07_INCOME_TYPE_DESC.md "Validation page") | Type of income | F990-T-SCHED-A-PART-07 | text | 990-T | 1.7% |
| [`TA_07_INVESTMENT_INCM_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_07_INVESTMENT_INCM_DEDUCTION.md "Validation page") | Deductions directly connected to income | F990-T-SCHED-A-PART-07 | numeric | 990-T | 1.6% |
| [`TA_07_INVESTMENT_INCM_SET_ASIDES`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_07_INVESTMENT_INCM_SET_ASIDES.md "Validation page") | Set-asides | F990-T-SCHED-A-PART-07 | numeric | 990-T | 1.6% |
| [`TA_07_INVESTMENT_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_07_INVESTMENT_INCOME.md "Validation page") | Amount of income | F990-T-SCHED-A-PART-07 | numeric | 990-T | 1.6% |

### Part VIII - Exploited Exempt Activity Income, Other Than Advertising Income

`TA-P08-T01-EXPLOITED-ACTIVITY-INCOME`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_08_EXPLOITED_ACTIVITY_DESC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_08_EXPLOITED_ACTIVITY_DESC.md "Validation page") | Exploited activity description | F990-T-SCHED-A-PART-08-LINE-01 | text | 990-T | 1.9% |
| [`TA_08_EXPLOITED_CNSLDTD_ACTY_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_08_EXPLOITED_CNSLDTD_ACTY_CD.md "Validation page") | Exploited consolidated activities | F990-T-SCHED-A-PART-08-LINE-01 | text | 990-T | 0.3% |
| [`TA_08_EXPLTD_EXMPT_ACTVTY_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_08_EXPLTD_EXMPT_ACTVTY_INCM.md "Validation page") | Gross unrelated business income - exploited activity | F990-T-SCHED-A-PART-08-LINE-02 | numeric | 990-T | 7.6% |
| [`TA_08_EXPLOITED_EXPNSS_CNNCT_UBI`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_08_EXPLOITED_EXPNSS_CNNCT_UBI.md "Validation page") | Expenses - exploited activity | F990-T-SCHED-A-PART-08-LINE-03 | numeric | 990-T | 7.8% |
| [`TA_08_EXPLOITED_ACTVTY_NT_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_08_EXPLOITED_ACTVTY_NT_INCOME.md "Validation page") | Net Income - exploited activity | F990-T-SCHED-A-PART-08-LINE-04 | numeric | 990-T | 7.7% |
| [`TA_08_GROSS_INCOME_ACTY_NOT_UBI`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_08_GROSS_INCOME_ACTY_NOT_UBI.md "Validation page") | Gross income - activity not unrelated business | F990-T-SCHED-A-PART-08-LINE-05 | numeric | 990-T | 7.5% |
| [`TA_08_GRSS_INCM_ACTY_NT_UB_EXPNS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_08_GRSS_INCM_ACTY_NT_UB_EXPNS.md "Validation page") | Expenses - activity not unrelated business | F990-T-SCHED-A-PART-08-LINE-06 | numeric | 990-T | 7.5% |
| [`TA_08_EXPLTD_EXCSS_EXMPT_EXPNSS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_08_EXPLTD_EXCSS_EXMPT_EXPNSS.md "Validation page") | Exploited excess exempt expenses | F990-T-SCHED-A-PART-08-LINE-07 | numeric | 990-T | 7.7% |

### Part IX - Advertising Income

`TA-P09-T01-ADVERTISING-INCOME`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_09_TOTAL_GRSS_ADVRTSNG_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_09_TOTAL_GRSS_ADVRTSNG_INCOME.md "Validation page") | Total gross advertising income of line 2, columns A through D | F990-T-SCHED-A-PART-09-LINE-02A | numeric | 990-T | 55.1% |
| [`TA_09_TOTAL_DIRECT_ADVRTSNG_COST`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_09_TOTAL_DIRECT_ADVRTSNG_COST.md "Validation page") | Total direct advertising of line 3, columns A through D | F990-T-SCHED-A-PART-09-LINE-03A | numeric | 990-T | 54.6% |
| [`TA_09_TOT_EXCSS_RDRSHP_COSTS_DED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_09_TOT_EXCSS_RDRSHP_COSTS_DED.md "Validation page") | Total excess readership cost allowed as a deduction of line 8, columns A through D | F990-T-SCHED-A-PART-09-LINE-08A | numeric | 990-T | 53.3% |

`TA-P09-T02-ADVERTISING-INCOME-INCM-PERIODICAL`MANYone row per repeated
item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_09_ADVERTISED_PRDCL_NAME_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_09_ADVERTISED_PRDCL_NAME_TXT.md "Validation page") | Name of periodical containing advertising | F990-T-SCHED-A-PART-09-LINE-01A | text | 990-T | 8.6% |
| [`TA_09_CONSOLIDATED_PERIODICAL_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_09_CONSOLIDATED_PERIODICAL_X.md "Validation page") | Reporting two or more periodicals on a consolidated basis | F990-T-SCHED-A-PART-09-LINE-01A | checkbox | 990-T | 1.4% |
| [`TA_09_GROSS_ADVERTISING_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_09_GROSS_ADVERTISING_INCOME.md "Validation page") | Gross advertising income | F990-T-SCHED-A-PART-09-LINE-02 | numeric | 990-T | 8.4% |
| [`TA_09_DIRECT_ADVERTISING_COST`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_09_DIRECT_ADVERTISING_COST.md "Validation page") | Direct advertising cost by periodical | F990-T-SCHED-A-PART-09-LINE-03 | numeric | 990-T | 7.9% |
| [`TA_09_ADVERTISING_GAIN_LOSS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_09_ADVERTISING_GAIN_LOSS.md "Validation page") | Advertising gain/loss | F990-T-SCHED-A-PART-09-LINE-04 | numeric | 990-T | 7.9% |
| [`TA_09_READERSHIP_COSTS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_09_READERSHIP_COSTS.md "Validation page") | Readership costs | F990-T-SCHED-A-PART-09-LINE-05 | numeric | 990-T | 3.3% |
| [`TA_09_CIRCULATION_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_09_CIRCULATION_INCOME.md "Validation page") | Circulation income | F990-T-SCHED-A-PART-09-LINE-06 | numeric | 990-T | 2.2% |
| [`TA_09_EXCESS_READERSHIP_COSTS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_09_EXCESS_READERSHIP_COSTS.md "Validation page") | Excess readership cost | F990-T-SCHED-A-PART-09-LINE-07 | numeric | 990-T | 3.2% |
| [`TA_09_EXCESS_RDRSHP_COSTS_DED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_09_EXCESS_RDRSHP_COSTS_DED.md "Validation page") | Excess readership cost allowed as a deduction | F990-T-SCHED-A-PART-09-LINE-08 | numeric | 990-T | 3.5% |

### Part X - Compensation of Officers, Directors, and Trustees

`TA-P10-T01-COMPENSATION-OFFICERS`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_10_TOTAL_UNRLTD_BUSINESS_COMP`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_10_TOTAL_UNRLTD_BUSINESS_COMP.md "Validation page") | Total compensation attributed to unrelated business | F990-T-SCHED-A-PART-10 | numeric | 990-T | 53.2% |

`TA-P10-T02-COMPENSATION-OFFICERS-OFFICER-DIR-TRST-COMP`MANYone row per
repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_10_BUSINESS_NAME_LINE_1_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_10_BUSINESS_NAME_LINE_1_TXT.md "Validation page") | Business name line 1 | F990-T-SCHED-A-PART-10 | text | 990-T | \<0.1% |
| [`TA_10_PERSON_NM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_10_PERSON_NM.md "Validation page") | Name - Person | F990-T-SCHED-A-PART-10 | text | 990-T | 3.0% |
| [`TA_10_TIME_DEVOTED_BUSINESS_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_10_TIME_DEVOTED_BUSINESS_PCT.md "Validation page") | Percentage time devoted to business | F990-T-SCHED-A-PART-10 | numeric | 990-T | 2.9% |
| [`TA_10_TITLE_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_10_TITLE_TXT.md "Validation page") | Title | F990-T-SCHED-A-PART-10 | text | 990-T | 2.9% |
| [`TA_10_UNRELATED_BUSINESS_COMP`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_10_UNRELATED_BUSINESS_COMP.md "Validation page") | Compensation attributed to unrelated business | F990-T-SCHED-A-PART-10 | numeric | 990-T | 3.0% |

### Part XI - Supplemental Information

`TA-P11-T01-SUPPLEMENTAL-INFO-ITMZD`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TA_11_EXPLANATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_11_EXPLANATION.md "Validation page") | Amount | F990-T-SCHED-A-PART-11 | numeric | 990-T | 0.2% |
| [`TA_11_EXPLANATION_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_11_EXPLANATION_TXT.md "Validation page") | Explanation | F990-T-SCHED-A-PART-11 | text | 990-T | 0.8% |
| [`TA_11_LINE_NUM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_11_LINE_NUM.md "Validation page") | Form line number | F990-T-SCHED-A-PART-11 | text | 990-T | 0.8% |
| [`TA_11_PART_NUM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TA/TA_11_PART_NUM.md "Validation page") | Part number | F990-T-SCHED-A-PART-11 | text | 990-T | 0.8% |

## Forms Filed With the 990-T: Depreciation, Capital Gains, Credits and Minimum Tax

*Filed with: 990-T, when they apply. 2,601 variables in 126 tables.*

### Form 4562 - Depreciation and Amortization

`TX-P01-T01-F4562`MANYone row per repeated item

[TABLE]

`TX-P01-T02-F4562-GDS-5-YEAR-PROPERTY`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_G5YP_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G5YP_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 1.0% |
| [`TX_01_G5YP_DPRCTN_CONVENTION_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G5YP_DPRCTN_CONVENTION_CD.md "Validation page") | Convention | F990-T-IRS4562-PART-01-LINE-19A | text | 990-T | 1.0% |
| [`TX_01_G5YP_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G5YP_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 1.0% |
| [`TX_01_G5YP_DPRCTN_METHOD_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G5YP_DPRCTN_METHOD_CD.md "Validation page") | Method | F990-T-IRS4562-PART-01-LINE-19A | text | 990-T | 1.0% |
| [`TX_01_G5YP_RECOVERY_PRD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G5YP_RECOVERY_PRD.md "Validation page") | Recovery period | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 1.0% |

`TX-P01-T03-F4562-GDS-7-YEAR-PROPERTY`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_G7YP_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G7YP_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 1.0% |
| [`TX_01_G7YP_DPRCTN_CONVENTION_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G7YP_DPRCTN_CONVENTION_CD.md "Validation page") | Convention | F990-T-IRS4562-PART-01-LINE-19A | text | 990-T | 1.0% |
| [`TX_01_G7YP_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G7YP_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 1.0% |
| [`TX_01_G7YP_DPRCTN_METHOD_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G7YP_DPRCTN_METHOD_CD.md "Validation page") | Method | F990-T-IRS4562-PART-01-LINE-19A | text | 990-T | 1.0% |
| [`TX_01_G7YP_RECOVERY_PRD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G7YP_RECOVERY_PRD.md "Validation page") | Recovery period | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 1.0% |

`TX-P01-T04-F4562-GDS-NON-RSDNTL-REAL`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_GNRRP_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_GNRRP_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-19I | numeric | 990-T | 0.9% |
| [`TX_01_GNRRP_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_GNRRP_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-19I | numeric | 990-T | 0.9% |
| [`TX_01_GNRRP_MNTH_YR_PLCD_SRVC_DT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_GNRRP_MNTH_YR_PLCD_SRVC_DT.md "Validation page") | Month and year placed in service | F990-T-IRS4562-PART-01-LINE-19I | date | 990-T | 0.9% |

`TX-P01-T05-F4562-MORE-THAN-HALF-BUSINESS`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_MTHBUP_PROPERTY_DESC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_MTHBUP_PROPERTY_DESC.md "Validation page") | Type of property | F990-T-IRS4562-PART-01-LINE-26A | text | 990-T | 0.8% |
| [`TX_01_MTHBUP_PLACED_SERVICE_DT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_MTHBUP_PLACED_SERVICE_DT.md "Validation page") | Date placed in service | F990-T-IRS4562-PART-01-LINE-26B | date | 990-T | 0.8% |
| [`TX_01_MTHBP_BSNSS_INVSTMN_US_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_MTHBP_BSNSS_INVSTMN_US_PCT.md "Validation page") | Business/Investment use percentage | F990-T-IRS4562-PART-01-LINE-26C | numeric | 990-T | 0.8% |
| [`TX_01_MTHBUP_COST_OR_OTHER_BASIS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_MTHBUP_COST_OR_OTHER_BASIS.md "Validation page") | Cost or other basis | F990-T-IRS4562-PART-01-LINE-26D | numeric | 990-T | 0.8% |
| [`TX_01_MTHBUP_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_MTHBUP_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-26E | numeric | 990-T | 0.8% |
| [`TX_01_MTHBUP_RECOVERY_PRD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_MTHBUP_RECOVERY_PRD.md "Validation page") | Recovery period | F990-T-IRS4562-PART-01-LINE-26F | numeric | 990-T | 0.8% |
| [`TX_01_DEPREC_MTHD_CNVNTN_TYPE_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_DEPREC_MTHD_CNVNTN_TYPE_CD.md "Validation page") | Method/Convention | F990-T-IRS4562-PART-01-LINE-26G | text | 990-T | 0.8% |
| [`TX_01_MTHBUP_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_MTHBUP_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-26H | numeric | 990-T | 0.6% |
| [`TX_01_ELECTED_SECTION_179_COST`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_ELECTED_SECTION_179_COST.md "Validation page") | Elected section 179 cost | F990-T-IRS4562-PART-01-LINE-26I | numeric | 990-T | \<0.1% |

`TX-P01-T06-F4562-GDS-15-YEAR-PROPERTY`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_G1YP_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G1YP_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 0.7% |
| [`TX_01_G1YP_DPRCTN_CONVENTION_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G1YP_DPRCTN_CONVENTION_CD.md "Validation page") | Convention | F990-T-IRS4562-PART-01-LINE-19A | text | 990-T | 0.7% |
| [`TX_01_G1YP_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G1YP_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 0.7% |
| [`TX_01_G1YP_DPRCTN_METHOD_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G1YP_DPRCTN_METHOD_CD.md "Validation page") | Method | F990-T-IRS4562-PART-01-LINE-19A | text | 990-T | 0.7% |
| [`TX_01_G1YP_RECOVERY_PRD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G1YP_RECOVERY_PRD.md "Validation page") | Recovery period | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 0.7% |

`TX-P01-T07-F4562-ELECTED-PROPERTY`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_EP_PROPERTY_DESC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_EP_PROPERTY_DESC.md "Validation page") | Description of property | F990-T-IRS4562-PART-01-LINE-06A | text | 990-T | 0.2% |
| [`TX_01_COST_FOR_BUSINESS_USE_ONLY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_COST_FOR_BUSINESS_USE_ONLY.md "Validation page") | Cost (business use only) | F990-T-IRS4562-PART-01-LINE-06B | numeric | 990-T | 0.4% |
| [`TX_01_ELECTED_COST`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_ELECTED_COST.md "Validation page") | Elected cost | F990-T-IRS4562-PART-01-LINE-06C | numeric | 990-T | 0.4% |

`TX-P01-T08-F4562-GDS-NON-RSDNTL-REAL`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_GNRRPS_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_GNRRPS_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-19I | numeric | 990-T | 0.2% |
| [`TX_01_GNRRPS_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_GNRRPS_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-19I | numeric | 990-T | 0.2% |
| [`TX_01_GNRRPS_RECOVERY_PRD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_GNRRPS_RECOVERY_PRD.md "Validation page") | Recovery period | F990-T-IRS4562-PART-01-LINE-19I | numeric | 990-T | 0.2% |
| [`TX_01_GNRR_MNT_YR_PLCD_SRVC_DT_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_GNRR_MNT_YR_PLCD_SRVC_DT_2.md "Validation page") | Month and year placed in service | F990-T-IRS4562-PART-01-LINE-19I | date | 990-T | 0.1% |

`TX-P01-T09-F4562-GDS-RESIDENTIAL-RENTAL-PROPERTY`MANYone row per
repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_GRRP_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_GRRP_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-19H | numeric | 990-T | 0.2% |
| [`TX_01_GRRP_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_GRRP_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-19H | numeric | 990-T | 0.2% |
| [`TX_01_GRRP_MNTH_YR_PLCD_SRVC_DT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_GRRP_MNTH_YR_PLCD_SRVC_DT.md "Validation page") | Month and year placed in service | F990-T-IRS4562-PART-01-LINE-19H | date | 990-T | 0.2% |

`TX-P01-T10-F4562-GDS-10-YEAR-PROPERTY`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_G1YP_BASIS_DEPRECIATION_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G1YP_BASIS_DEPRECIATION_2.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 0.2% |
| [`TX_01_G1YP_DPRCTN_CNVNTN_CD_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G1YP_DPRCTN_CNVNTN_CD_2.md "Validation page") | Convention | F990-T-IRS4562-PART-01-LINE-19A | text | 990-T | 0.2% |
| [`TX_01_G1YP_DPRCTN_DEDUCTION_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G1YP_DPRCTN_DEDUCTION_2.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 0.2% |
| [`TX_01_G1YP_DPRCTN_METHOD_CD_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G1YP_DPRCTN_METHOD_CD_2.md "Validation page") | Method | F990-T-IRS4562-PART-01-LINE-19A | text | 990-T | 0.2% |
| [`TX_01_G1YP_RECOVERY_PRD_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G1YP_RECOVERY_PRD_2.md "Validation page") | Recovery period | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 0.2% |

`TX-P01-T11-F4562-AMORTIZATION-INFO-TABLE`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_COST_DESC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_COST_DESC.md "Validation page") | Description of costs | F990-T-IRS4562-PART-01-LINE-42A | text | 990-T | 0.1% |
| [`TX_01_AMORTIZATION_BEGIN_DT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_AMORTIZATION_BEGIN_DT.md "Validation page") | Date amortization begins | F990-T-IRS4562-PART-01-LINE-42B | date | 990-T | 0.1% |
| [`TX_01_AMORTIZABLE`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_AMORTIZABLE.md "Validation page") | Amortization amount | F990-T-IRS4562-PART-01-LINE-42C | numeric | 990-T | 0.1% |
| [`TX_01_CODE_SECTION_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_CODE_SECTION_TXT.md "Validation page") | Code section | F990-T-IRS4562-PART-01-LINE-42D | text | 990-T | 0.1% |
| [`TX_01_AMORTIZATION_PRD_PCT_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_AMORTIZATION_PRD_PCT_TXT.md "Validation page") | Amortization period or percentage | F990-T-IRS4562-PART-01-LINE-42E | text | 990-T | 0.1% |
| [`TX_01_AMORTIZATION_THIS_YEAR`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_AMORTIZATION_THIS_YEAR.md "Validation page") | Amortization for this year | F990-T-IRS4562-PART-01-LINE-42F | numeric | 990-T | 0.1% |

`TX-P01-T12-F4562-GDS-3-YEAR-PROPERTY`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_G3YP_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G3YP_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 0.1% |
| [`TX_01_G3YP_DPRCTN_CONVENTION_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G3YP_DPRCTN_CONVENTION_CD.md "Validation page") | Convention | F990-T-IRS4562-PART-01-LINE-19A | text | 990-T | 0.1% |
| [`TX_01_G3YP_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G3YP_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 0.1% |
| [`TX_01_G3YP_DPRCTN_METHOD_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G3YP_DPRCTN_METHOD_CD.md "Validation page") | Method | F990-T-IRS4562-PART-01-LINE-19A | text | 990-T | 0.1% |
| [`TX_01_G3YP_RECOVERY_PRD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G3YP_RECOVERY_PRD.md "Validation page") | Recovery period | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 0.1% |

`TX-P01-T13-F4562-GDS-20-YEAR-PROPERTY`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_G2YP_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G2YP_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 0.1% |
| [`TX_01_G2YP_DPRCTN_CONVENTION_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G2YP_DPRCTN_CONVENTION_CD.md "Validation page") | Convention | F990-T-IRS4562-PART-01-LINE-19A | text | 990-T | 0.1% |
| [`TX_01_G2YP_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G2YP_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 0.1% |
| [`TX_01_G2YP_DPRCTN_METHOD_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G2YP_DPRCTN_METHOD_CD.md "Validation page") | Method | F990-T-IRS4562-PART-01-LINE-19A | text | 990-T | 0.1% |
| [`TX_01_G2YP_RECOVERY_PRD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G2YP_RECOVERY_PRD.md "Validation page") | Recovery period | F990-T-IRS4562-PART-01-LINE-19A | numeric | 990-T | 0.1% |

`TX-P01-T14-F4562-ADS-CLASS-LIFE-PROPERTY`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_ACLP_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_ACLP_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-20A | numeric | 990-T | 0.1% |
| [`TX_01_ACLP_DPRCTN_CONVENTION_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_ACLP_DPRCTN_CONVENTION_CD.md "Validation page") | Convention | F990-T-IRS4562-PART-01-LINE-20A | text | 990-T | 0.1% |
| [`TX_01_ACLP_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_ACLP_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-20A | numeric | 990-T | 0.1% |
| [`TX_01_ACLP_RECOVERY_PRD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_ACLP_RECOVERY_PRD.md "Validation page") | Recovery period | F990-T-IRS4562-PART-01-LINE-20A | numeric | 990-T | 0.1% |

`TX-P01-T15-F4562-VEHICLE-USAGE`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_BUSINESS_MILES_CNT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_BUSINESS_MILES_CNT.md "Validation page") | Total business/investment miles driven during the year | F990-T-IRS4562-PART-01-LINE-30 | numeric | 990-T | \<0.1% |
| [`TX_01_COMMUTING_MILES_CNT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_COMMUTING_MILES_CNT.md "Validation page") | Total commuting miles driven during the year | F990-T-IRS4562-PART-01-LINE-31 | numeric | 990-T | \<0.1% |
| [`TX_01_OTHER_PERSONAL_MILES_CNT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_OTHER_PERSONAL_MILES_CNT.md "Validation page") | Total other personal (noncommuting) miles driven | F990-T-IRS4562-PART-01-LINE-32 | numeric | 990-T | \<0.1% |
| [`TX_01_TOTAL_MILES_CNT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_TOTAL_MILES_CNT.md "Validation page") | Total miles driven during the year | F990-T-IRS4562-PART-01-LINE-33 | numeric | 990-T | \<0.1% |
| [`TX_01_VHCL_AVLBL_OFF_DTY_HRS_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_VHCL_AVLBL_OFF_DTY_HRS_X.md "Validation page") | Was the vehicle available for personal use during off-duty hours? | F990-T-IRS4562-PART-01-LINE-34 | checkbox | 990-T | \<0.1% |
| [`TX_01_USED_PRIMARILY_BY_OWNER_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_USED_PRIMARILY_BY_OWNER_X.md "Validation page") | Was the vehicle used primarily by a more than 5% owner or related person? | F990-T-IRS4562-PART-01-LINE-35 | checkbox | 990-T | \<0.1% |
| [`TX_01_ANOTHER_VHCL_PRSNL_USE_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_ANOTHER_VHCL_PRSNL_USE_X.md "Validation page") | Is another vehicle available for personal use? | F990-T-IRS4562-PART-01-LINE-36 | checkbox | 990-T | \<0.1% |

`TX-P01-T16-F4562-ADS-40-YEAR-PROPERTY`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_A4YP_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_A4YP_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-20D | numeric | 990-T | \<0.1% |
| [`TX_01_A4YP_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_A4YP_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-20D | numeric | 990-T | \<0.1% |
| [`TX_01_A4YP_MNTH_YR_PLCD_SRVC_DT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_A4YP_MNTH_YR_PLCD_SRVC_DT.md "Validation page") | Month and year placed in service | F990-T-IRS4562-PART-01-LINE-20D | date | 990-T | \<0.1% |

`TX-P01-T17-F4562-GDS-25-YEAR-PROPERTY`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_G2YP_BASIS_DEPRECIATION_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G2YP_BASIS_DEPRECIATION_2.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-19G | numeric | 990-T | \<0.1% |
| [`TX_01_G2YP_DPRCTN_CNVNTN_CD_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G2YP_DPRCTN_CNVNTN_CD_2.md "Validation page") | Convention | F990-T-IRS4562-PART-01-LINE-19G | text | 990-T | \<0.1% |
| [`TX_01_G2YP_DPRCTN_DEDUCTION_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_G2YP_DPRCTN_DEDUCTION_2.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-19G | numeric | 990-T |  |

`TX-P01-T18-F4562-LESS-THAN-HALF-BUSINESS`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_LTHBUP_PROPERTY_DESC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_LTHBUP_PROPERTY_DESC.md "Validation page") | Type of property | F990-T-IRS4562-PART-01-LINE-27A | text | 990-T | \<0.1% |
| [`TX_01_LTHBUP_PLACED_SERVICE_DT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_LTHBUP_PLACED_SERVICE_DT.md "Validation page") | Date placed in service | F990-T-IRS4562-PART-01-LINE-27B | date | 990-T | \<0.1% |
| [`TX_01_LTHBP_BSNSS_INVSTMN_US_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_LTHBP_BSNSS_INVSTMN_US_PCT.md "Validation page") | Business/Investment use percentage | F990-T-IRS4562-PART-01-LINE-27C | numeric | 990-T | \<0.1% |
| [`TX_01_LTHBUP_COST_OR_OTHER_BASIS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_LTHBUP_COST_OR_OTHER_BASIS.md "Validation page") | Cost or other basis | F990-T-IRS4562-PART-01-LINE-27D | numeric | 990-T | \<0.1% |
| [`TX_01_LTHBUP_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_LTHBUP_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-27E | numeric | 990-T | \<0.1% |
| [`TX_01_LTHBUP_RECOVERY_PRD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_LTHBUP_RECOVERY_PRD.md "Validation page") | Recovery period | F990-T-IRS4562-PART-01-LINE-27F | numeric | 990-T | \<0.1% |
| [`TX_01_DEPRECIATION_CNVNTN_PRE_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_DEPRECIATION_CNVNTN_PRE_CD.md "Validation page") | Convention | F990-T-IRS4562-PART-01-LINE-27G | text | 990-T | \<0.1% |
| [`TX_01_LTHBUP_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_LTHBUP_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-27H | numeric | 990-T | \<0.1% |

`TX-P01-T19-F4562-ADS-12-YEAR-PROPERTY`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_A1YP_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_A1YP_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-20B | numeric | 990-T | \<0.1% |
| [`TX_01_A1YP_DPRCTN_CONVENTION_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_A1YP_DPRCTN_CONVENTION_CD.md "Validation page") | Convention | F990-T-IRS4562-PART-01-LINE-20B | text | 990-T | \<0.1% |
| [`TX_01_A1YP_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_A1YP_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-20B | numeric | 990-T | \<0.1% |

`TX-P01-T20-F4562-ADS-30-YEAR-PROPERTY`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_01_A3YP_BASIS_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_A3YP_BASIS_DEPRECIATION.md "Validation page") | Basis for depreciation | F990-T-IRS4562-PART-01-LINE-20C | numeric | 990-T | \<0.1% |
| [`TX_01_A3YP_DPRCTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_A3YP_DPRCTN_DEDUCTION.md "Validation page") | Depreciation deduction | F990-T-IRS4562-PART-01-LINE-20C | numeric | 990-T | \<0.1% |
| [`TX_01_A3YP_MNTH_YR_PLCD_SRVC_DT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_01_A3YP_MNTH_YR_PLCD_SRVC_DT.md "Validation page") | Month and year placed in service | F990-T-IRS4562-PART-01-LINE-20C | date | 990-T | \<0.1% |

### Form 1120 Schedule D - Capital Gains and Losses (corporations)

`TX-P02-T00-F1120-SCHEDULE-D`ONEone row per filing

[TABLE]

### Form 8949 - Sales and Other Dispositions of Capital Assets

`TX-P03-T01-F8949-LONG-TERM-CAPITAL-GAIN`MANYone row per repeated item

[TABLE]

`TX-P03-T02-F8949-CAPITAL-GAIN-AND-LOSS`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_03_CGLA_ACQUIRED_DT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_ACQUIRED_DT.md "Validation page") | Date acquired | F990-T-IRS8949-PART-03-LINE-01 | date | 990-T | 0.4% |
| [`TX_03_CGLA_ADJSTMNTS_GN_LOSS_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_ADJSTMNTS_GN_LOSS_CD.md "Validation page") | Code(s) from instructions | F990-T-IRS8949-PART-03-LINE-01 | text | 990-T | 0.1% |
| [`TX_03_CGLA_ADJUSTMENTS_GAIN_LOSS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_ADJUSTMENTS_GAIN_LOSS.md "Validation page") | Amount of adjustment | F990-T-IRS8949-PART-03-LINE-01 | numeric | 990-T | 1.7% |
| [`TX_03_CGLA_COST_OR_OTHER_BASIS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_COST_OR_OTHER_BASIS.md "Validation page") | Cost or other basis | F990-T-IRS8949-PART-03-LINE-01 | numeric | 990-T | 2.3% |
| [`TX_03_CGLA_DATE_ACQRD_INHRTD_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_DATE_ACQRD_INHRTD_CD.md "Validation page") | Date acquired text | F990-T-IRS8949-PART-03-LINE-01 | text | 990-T | 1.2% |
| [`TX_03_CGLA_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_EIN_2.md "Validation page") | ENTITY IDENTIFICATION NUMBER | F990-T-IRS8949-PART-03-LINE-01 | text | 990-T | \<0.1% |
| [`TX_03_CGLA_GAIN_OR_LOSS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_GAIN_OR_LOSS.md "Validation page") | Gain or loss | F990-T-IRS8949-PART-03-LINE-01 | numeric | 990-T | 11.2% |
| [`TX_03_CGLA_PROCEEDS_SALES_PRICE`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_PROCEEDS_SALES_PRICE.md "Validation page") | Proceeds (sales price) | F990-T-IRS8949-PART-03-LINE-01 | numeric | 990-T | 2.5% |
| [`TX_03_CGLA_PROPERTY_DESC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_PROPERTY_DESC.md "Validation page") | Description of property | F990-T-IRS8949-PART-03-LINE-01 | text | 990-T | 11.1% |
| [`TX_03_CGLA_SOLD_OR_DISPOSED_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_SOLD_OR_DISPOSED_CD.md "Validation page") | Date sold or disposed text | F990-T-IRS8949-PART-03-LINE-01 | text | 990-T | \<0.1% |
| [`TX_03_CGLA_SOLD_OR_DISPOSED_DT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_SOLD_OR_DISPOSED_DT.md "Validation page") | Date sold or disposed | F990-T-IRS8949-PART-03-LINE-01 | date | 990-T | 0.8% |

`TX-P03-T03-F8949-SHORT-TERM-CAPITAL-GAIN`MANYone row per repeated item

[TABLE]

`TX-P03-T04-F8949-CAPITAL-GAIN-AND-LOSS`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_03_CGLA_ACQUIRED_DT_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_ACQUIRED_DT_2.md "Validation page") | Date acquired | F990-T-IRS8949-PART-03-LINE-01 | date | 990-T | 0.2% |
| [`TX_03_CGLA_ADJSTMNTS_GAIN_LOSS_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_ADJSTMNTS_GAIN_LOSS_2.md "Validation page") | Amount of adjustment | F990-T-IRS8949-PART-03-LINE-01 | numeric | 990-T | 1.5% |
| [`TX_03_CGLA_ADJSTMNTS_GN_LSS_CD_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_ADJSTMNTS_GN_LSS_CD_2.md "Validation page") | Code(s) from instructions | F990-T-IRS8949-PART-03-LINE-01 | text | 990-T | 0.1% |
| [`TX_03_CGLA_COST_OR_OTHER_BASIS_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_COST_OR_OTHER_BASIS_2.md "Validation page") | Cost or other basis | F990-T-IRS8949-PART-03-LINE-01 | numeric | 990-T | 1.9% |
| [`TX_03_CGLA_DT_ACQRD_INHRTD_CD_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_DT_ACQRD_INHRTD_CD_2.md "Validation page") | Date acquired text | F990-T-IRS8949-PART-03-LINE-01 | text | 990-T | 0.9% |
| [`TX_03_CGLA_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_EIN.md "Validation page") | ENTITY IDENTIFICATION NUMBER | F990-T-IRS8949-PART-03-LINE-01 | text | 990-T | \<0.1% |
| [`TX_03_CGLA_GAIN_OR_LOSS_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_GAIN_OR_LOSS_2.md "Validation page") | Gain or loss | F990-T-IRS8949-PART-03-LINE-01 | numeric | 990-T | 9.2% |
| [`TX_03_CGLA_PRCDS_SALES_PRICE_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_PRCDS_SALES_PRICE_2.md "Validation page") | Proceeds (sales price) | F990-T-IRS8949-PART-03-LINE-01 | numeric | 990-T | 1.9% |
| [`TX_03_CGLA_PROPERTY_DESC_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_PROPERTY_DESC_2.md "Validation page") | Description of property | F990-T-IRS8949-PART-03-LINE-01 | text | 990-T | 9.1% |
| [`TX_03_CGLA_SOLD_OR_DISPOSED_CD_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_SOLD_OR_DISPOSED_CD_2.md "Validation page") | Date sold or disposed text | F990-T-IRS8949-PART-03-LINE-01 | text | 990-T | \<0.1% |
| [`TX_03_CGLA_SOLD_OR_DISPOSED_DT_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_03_CGLA_SOLD_OR_DISPOSED_DT_2.md "Validation page") | Date sold or disposed | F990-T-IRS8949-PART-03-LINE-01 | date | 990-T | 0.5% |

### Form 1041 Schedule D - Capital Gains and Losses (trusts)

`TX-P04-T00-F1041-SCHEDULE-D`ONEone row per filing

[TABLE]

### Form 3800 - General Business Credit

`TX-P05-T00-F3800`ONEone row per filing

[TABLE]

`TX-P05-T01-F3800-GENERAL-BUS-CR-FROM`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_05_BC_CRRNT_YR_GNRL_BUS_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_BC_CRRNT_YR_GNRL_BUS_CR_3.md "Validation page") | Current year general business credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_BC_SM_ALLWBL_GNRL_BUS_CR_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_BC_SM_ALLWBL_GNRL_BUS_CR_4.md "Validation page") | Sum of allowable general business credit amount | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_BC_TOTAL_BSNSS_CREDITS_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_BC_TOTAL_BSNSS_CREDITS_2.md "Validation page") | Total Business Credits Amount | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_BPC_BIOFUEL_PRDCR_CREDIT_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_BPC_BIOFUEL_PRDCR_CREDIT_3.md "Validation page") | Biofuel producer credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_BPC_PASS_THRGH_ENTITY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_BPC_PASS_THRGH_ENTITY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CAMVC_PASS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CAMVC_PASS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CBRAFC_PSS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CBRAFC_PSS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CBRF_BDSL_RNWB_AVN_FL_CR_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CBRF_BDSL_RNWB_AVN_FL_CR_2.md "Validation page") | Current year biodiesel, renewable diesel, and sustainable aviation fuels credit (Form 8864) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CEEA_PASS_THRGH_ENTITY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CEEA_PASS_THRGH_ENTITY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CEORC_PASS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CEORC_PASS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CHC_CRR_YR_ENG_EFF_HM_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CHC_CRR_YR_ENG_EFF_HM_CR_3.md "Validation page") | Current year energy efficient home credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CHC_PSS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CHC_PSS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CIRC_CY_INCRSNG_RSRCH_CR_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CIRC_CY_INCRSNG_RSRCH_CR_2.md "Validation page") | Current year credit for increasing research activities | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CIRC_PASS_THRGH_ENTITY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CIRC_PASS_THRGH_ENTITY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CLH_CRR_YR_LW_INC_HSN_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CLH_CRR_YR_LW_INC_HSN_CR_3.md "Validation page") | Current year low-income housing credit (carryforward only) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CLIHC_PASS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CLIHC_PASS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CMV_CRR_YR_ALT_MTR_VH_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CMV_CRR_YR_ALT_MTR_VH_CR_3.md "Validation page") | Current year alternative motor vehicle credit (Form 8910) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CPCCFC_PSS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CPCCFC_PSS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CPC_PRV_CHL_CR_FCL_CR_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CPC_PRV_CHL_CR_FCL_CR_2.md "Validation page") | Current Year Credit for employer-provided child care facilities | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CRC_CRRN_YR_ALT_RFLNG_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CRC_CRRN_YR_ALT_RFLNG_CR_3.md "Validation page") | Current year alternative fuel vehicle refueling credit(Form 8911) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CRC_CRRN_YR_RNWBL_ELC_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CRC_CRRN_YR_RNWBL_ELC_CR_3.md "Validation page") | Current year renewable electricity production credit (Form 8835, Part I) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CRC_ENHNCD_OL_RCVRY_CRDT_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CRC_ENHNCD_OL_RCVRY_CRDT_3.md "Validation page") | Enhanced oil recovery credit (Form 8830) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CREC_PASS_THRGH_ENTITY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CREC_PASS_THRGH_ENTITY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CSMT_CRD_EMPL_SS_MDCR_TX_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CSMT_CRD_EMPL_SS_MDCR_TX_3.md "Validation page") | Credit For Employer SS and Medicare Taxes | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CSMT_PSS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CSMT_PSS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CSP_YR_SML_EMP_PNS_PLN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CSP_YR_SML_EMP_PNS_PLN_2.md "Validation page") | Current Year credit for small employer pension plan | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CYC_CRRNT_YR_INVSTM_CRDT_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYC_CRRNT_YR_INVSTM_CRDT_2.md "Validation page") | Current year investment credit (Form 3468, Part II) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CYC_CY_INDN_EMPLYMN_CRDT_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYC_CY_INDN_EMPLYMN_CRDT_3.md "Validation page") | Current year indian employment credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CYDC_CRR_YR_DSBL_ACCS_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYDC_CRR_YR_DSBL_ACCS_CR_3.md "Validation page") | Current year disabled access credit (Form 8826) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CYDC_CRR_YR_ORP_DRG_CRDT_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYDC_CRR_YR_ORP_DRG_CRDT_3.md "Validation page") | Current year orphan drug credit (Form 8820) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CYIC_PSS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYIC_PSS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CYIEC_PASS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYIEC_PASS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CYODC_PASS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYODC_PASS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_C_CY_ENGY_EFFCNT_APPLNC_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_C_CY_ENGY_EFFCNT_APPLNC_2.md "Validation page") | Current year energy efficient appliance credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_DWPC_DFFRNT_WG_PYMNTS_CR_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_DWPC_DFFRNT_WG_PYMNTS_CR_2.md "Validation page") | Credit for employer differential wage payments | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_DWPC_PASS_THRGH_ENTITY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_DWPC_PASS_THRGH_ENTITY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_EAF8_ENTER_AMOUNT_F_8844_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_EAF8_ENTER_AMOUNT_F_8844_3.md "Validation page") | Enter amount from F8844 | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_EAF8_PASS_THRGH_ENTITY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_EAF8_PASS_THRGH_ENTITY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_ECPFML_PSS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_ECPFML_PSS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_ECPF_EMP_CR_PD_FML_MD_LV_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_ECPF_EMP_CR_PD_FML_MD_LV_3.md "Validation page") | Employer credit paid family medical leave | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_ERC_EMPLY_RTNTN_CREDIT_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_ERC_EMPLY_RTNTN_CREDIT_3.md "Validation page") | Employee retention credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_ERC_PASS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_ERC_PASS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_GNRL_BS_CR_NNPSSV_ACTY_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_GNRL_BS_CR_NNPSSV_ACTY_X.md "Validation page") | General business credit from non-passive activity | F990-T-IRS3800-PART-05 | checkbox | 990-T |  |
| [`TX_05_IC_INVESTMENT_CREDIT_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_IC_INVESTMENT_CREDIT_4.md "Validation page") | Investment Credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_IC_PASS_THRGH_ENTITY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_IC_PASS_THRGH_ENTITY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_IRC_PASS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_IRC_PASS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_IRC_RSRCH_ACTVTS_INCR_CR_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_IRC_RSRCH_ACTVTS_INCR_CR_4.md "Validation page") | Credit for increasing research activities | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_LIHC_LW_INCM_HSNG_CREDIT_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_LIHC_LW_INCM_HSNG_CREDIT_2.md "Validation page") | Low income housing credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_LIHC_PASS_THRGH_ENTITY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_LIHC_PASS_THRGH_ENTITY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_MRTTC_MN_RSC_TM_TRNNG_CR_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_MRTTC_MN_RSC_TM_TRNNG_CR_2.md "Validation page") | Mine rescue team training credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_MRTTC_PASS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_MRTTC_PASS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_OCYC_OTHR_CRRNT_YR_CRDT_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_OCYC_OTHR_CRRNT_YR_CRDT_3.md "Validation page") | Other current year credit amount | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_OCYC_PSS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_OCYC_PSS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_OSCA_OTHER_SPCFD_CREDIT_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_OSCA_OTHER_SPCFD_CREDIT_4.md "Validation page") | Other specified credit amount | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_OSCA_PSS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_OSCA_PSS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_QPD_ELC_DRV_MTR_VH_CR_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_QPD_ELC_DRV_MTR_VH_CR_2.md "Validation page") | Qualified plug-in electric drive motor vehicle credit (Form 8936) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_RCCF8_PSS_THRGH_ENTTY_EN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_RCCF8_PSS_THRGH_ENTTY_EN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_RCC_RNW_ELC_CL_CR_F_8835_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_RCC_RNW_ELC_CL_CR_F_8835_4.md "Validation page") | Renewable Electricity and Coal Credit (Form 8835) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_SHC_SMLL_EMPLYR_HP_CRDT_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_SHC_SMLL_EMPLYR_HP_CRDT_2.md "Validation page") | Small employer HIP credit amount | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_WC5_WRK_OPPRTNTY_CR_5884_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_WC5_WRK_OPPRTNTY_CR_5884_2.md "Validation page") | Work opportunity credit from F5884 | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_WOC5_PSS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_WOC5_PSS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |

`TX-P05-T02-F3800-GENERAL-BUS-CR-FROM`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_05_ACC_AGRCLTRL_CHMCLS_CRDT_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_ACC_AGRCLTRL_CHMCLS_CRDT_2.md "Validation page") | Agricultural chemicals security credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_AQEV_ALLWBL_QLFD_ELC_VEH_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_AQEV_ALLWBL_QLFD_ELC_VEH_3.md "Validation page") | Qualified plug-in electric vehicle credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_BC_CRRNT_YR_GNRL_BUS_CR_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_BC_CRRNT_YR_GNRL_BUS_CR_4.md "Validation page") | Current year general business credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_BC_SM_ALLWBL_GNRL_BUS_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_BC_SM_ALLWBL_GNRL_BUS_CR_3.md "Validation page") | Sum of allowable general business credit amount | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_BC_TOTAL_BSNSS_CREDITS_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_BC_TOTAL_BSNSS_CREDITS_4.md "Validation page") | Total Business Credits Amount | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_BPC_BIOFUEL_PRDCR_CREDIT_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_BPC_BIOFUEL_PRDCR_CREDIT_4.md "Validation page") | Biofuel producer credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CAMPC_PASS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CAMPC_PASS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CDC_CARBON_DXD_CREDIT_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CDC_CARBON_DXD_CREDIT_2.md "Validation page") | Carbon dioxide credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CEEHC_PASS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CEEHC_PASS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CESMT_PASS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CESMT_PASS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CGB_GN_BS_CR_ELC_LG_PRT_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CGB_GN_BS_CR_ELC_LG_PRT_3.md "Validation page") | General credits from an electing large partnership | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CHC_CRR_YR_ENG_EFF_HM_CR_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CHC_CRR_YR_ENG_EFF_HM_CR_4.md "Validation page") | Current year energy efficient home credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CIRC_CY_INCRSNG_RSRCH_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CIRC_CY_INCRSNG_RSRCH_CR_3.md "Validation page") | Current year credit for increasing research activities | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CIRC_PSS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CIRC_PSS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CLHC_PSS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CLHC_PSS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CLH_CRR_YR_LW_INC_HSN_CR_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CLH_CRR_YR_LW_INC_HSN_CR_4.md "Validation page") | Current year low-income housing credit (carryforward only) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CLS_CRR_YR_LW_SLF_DSL_CR_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CLS_CRR_YR_LW_SLF_DSL_CR_2.md "Validation page") | Current year low sulfur diesel fuel production credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CMPC_ADVNC_MNFCTR_PRD_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CMPC_ADVNC_MNFCTR_PRD_CR_3.md "Validation page") | Current year advanced manufacturing production credit (Form 7207) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CMV_CRR_YR_ALT_MTR_VH_CR_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CMV_CRR_YR_ALT_MTR_VH_CR_4.md "Validation page") | Current year alternative motor vehicle credit (Form 8910) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CNFC_CRRN_YR_NNCNV_FL_CR_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CNFC_CRRN_YR_NNCNV_FL_CR_2.md "Validation page") | Current year non-conventional fuel source credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CPC_PRV_CHL_CR_FCL_CR_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CPC_PRV_CHL_CR_FCL_CR_4.md "Validation page") | Current Year Credit for employer-provided child care facilities | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CRC_CRRN_YR_ALT_RFLNG_CR_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CRC_CRRN_YR_ALT_RFLNG_CR_4.md "Validation page") | Current year alternative fuel vehicle refueling credit(Form 8911) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CRC_CRRN_YR_RNWBL_ELC_CR_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CRC_CRRN_YR_RNWBL_ELC_CR_4.md "Validation page") | Current year renewable electricity production credit (Form 8835, Part I) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CRC_ENHNCD_OL_RCVRY_CRDT_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CRC_ENHNCD_OL_RCVRY_CRDT_4.md "Validation page") | Enhanced oil recovery credit (Form 8830) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CRC_PSS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CRC_PSS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CREC_PSS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CREC_PSS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CSMT_CRD_EMPL_SS_MDCR_TX_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CSMT_CRD_EMPL_SS_MDCR_TX_2.md "Validation page") | Credit For Employer SS and Medicare Taxes | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CSP_YR_SML_EMP_PNS_PLN_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CSP_YR_SML_EMP_PNS_PLN_3.md "Validation page") | Current Year credit for small employer pension plan | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CYBFC_CRRN_YR_BDSL_FL_CR_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYBFC_CRRN_YR_BDSL_FL_CR_2.md "Validation page") | Current year biodiesel fuels credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CYC_CRRNT_YR_INVSTM_CRDT_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYC_CRRNT_YR_INVSTM_CRDT_3.md "Validation page") | Current year investment credit (Form 3468, Part II) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CYC_CY_INDN_EMPLYMN_CRDT_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYC_CY_INDN_EMPLYMN_CRDT_4.md "Validation page") | Current year indian employment credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CYDC_CRR_YR_DSBL_ACCS_CR_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYDC_CRR_YR_DSBL_ACCS_CR_4.md "Validation page") | Current year disabled access credit (Form 8826) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CYDC_CRR_YR_ORP_DRG_CRDT_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYDC_CRR_YR_ORP_DRG_CRDT_4.md "Validation page") | Current year orphan drug credit (Form 8820) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_CYIC_PASS_THRGH_ENTITY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYIC_PASS_THRGH_ENTITY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CYNMC_PASS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYNMC_PASS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_CYNM_CRR_YR_NW_MRKT_CRDT_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_CYNM_CRR_YR_NW_MRKT_CRDT_2.md "Validation page") | Current year new markets credit (Form 8874) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_C_CY_ENGY_EFFCNT_APPLNC_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_C_CY_ENGY_EFFCNT_APPLNC_3.md "Validation page") | Current year energy efficient appliance credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_DSC_DSTLLD_SPRTS_CREDIT_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_DSC_DSTLLD_SPRTS_CREDIT_2.md "Validation page") | Current year distilled spirits credit (Form 8906) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_DWPC_DFFRNT_WG_PYMNTS_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_DWPC_DFFRNT_WG_PYMNTS_CR_3.md "Validation page") | Credit for employer differential wage payments | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_EAF8_ENTER_AMOUNT_F_8844_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_EAF8_ENTER_AMOUNT_F_8844_4.md "Validation page") | Enter amount from F8844 | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_EAF8_PSS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_EAF8_PSS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_ECPFM_PSS_THRGH_ENTTY_EN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_ECPFM_PSS_THRGH_ENTTY_EN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_ECPF_EMP_CR_PD_FML_MD_LV_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_ECPF_EMP_CR_PD_FML_MD_LV_4.md "Validation page") | Employer credit paid family medical leave | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_ERC_EMPLY_RTNTN_CREDIT_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_ERC_EMPLY_RTNTN_CREDIT_4.md "Validation page") | Employee retention credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_ERC_PASS_THRGH_ENTTY_EIN_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_ERC_PASS_THRGH_ENTTY_EIN_3.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_GENERAL_BUS_CR_PSSV_ACTY_X`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_GENERAL_BUS_CR_PSSV_ACTY_X.md "Validation page") | General business credit from passive activity | F990-T-IRS3800-PART-05 | checkbox | 990-T |  |
| [`TX_05_IC_INVESTMENT_CREDIT_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_IC_INVESTMENT_CREDIT_3.md "Validation page") | Investment Credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_IC_PASS_THROUGH_ENTITY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_IC_PASS_THROUGH_ENTITY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_IRC_PASS_THRGH_ENTITY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_IRC_PASS_THRGH_ENTITY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_IRC_RSRCH_ACTVTS_INCR_CR_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_IRC_RSRCH_ACTVTS_INCR_CR_2.md "Validation page") | Credit for increasing research activities | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_LIHC_LW_INCM_HSNG_CREDIT_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_LIHC_LW_INCM_HSNG_CREDIT_3.md "Validation page") | Low income housing credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_LIHC_PSS_THRGH_ENTTY_EIN_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_LIHC_PSS_THRGH_ENTTY_EIN_2.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_MRTTC_MN_RSC_TM_TRNNG_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_MRTTC_MN_RSC_TM_TRNNG_CR_3.md "Validation page") | Mine rescue team training credit | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_OCYC_OTHR_CRRNT_YR_CRDT_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_OCYC_OTHR_CRRNT_YR_CRDT_4.md "Validation page") | Other current year credit amount | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_OSCA_OTHER_SPCFD_CREDIT_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_OSCA_OTHER_SPCFD_CREDIT_2.md "Validation page") | Other specified credit amount | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_OSCA_PASS_THRGH_ENTITY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_OSCA_PASS_THRGH_ENTITY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_QPD_ELC_DRV_MTR_VH_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_QPD_ELC_DRV_MTR_VH_CR_3.md "Validation page") | Qualified plug-in electric drive motor vehicle credit (Form 8936) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_QRTM_QLFD_RLRD_TRCK_MNT_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_QRTM_QLFD_RLRD_TRCK_MNT_2.md "Validation page") | Qualified railroad track maintenance | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_RCC_RNW_ELC_CL_CR_F_8835_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_RCC_RNW_ELC_CL_CR_F_8835_3.md "Validation page") | Renewable Electricity and Coal Credit (Form 8835) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_RECCF8_PSS_THRGH_ENTTY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_RECCF8_PSS_THRGH_ENTTY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_REPC_PASS_THRGH_ENTITY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_REPC_PASS_THRGH_ENTITY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |
| [`TX_05_RPC_RNWBL_ELCTRCT_PRD_CR_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_RPC_RNWBL_ELCTRCT_PRD_CR_3.md "Validation page") | Renewable electricity production credit (Form 8835) | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_SHC_SMLL_EMPLYR_HP_CRDT_4`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_SHC_SMLL_EMPLYR_HP_CRDT_4.md "Validation page") | Small employer HIP credit amount | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_WC5_WRK_OPPRTNTY_CR_5884_3`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_WC5_WRK_OPPRTNTY_CR_5884_3.md "Validation page") | Work opportunity credit from F5884 | F990-T-IRS3800-PART-05 | numeric | 990-T |  |
| [`TX_05_WOC5_PASS_THRGH_ENTITY_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_05_WOC5_PASS_THRGH_ENTITY_EIN.md "Validation page") | EIN Of pass through entity | F990-T-IRS3800-PART-05 | text | 990-T |  |

`TX-P05-T03-F3800-FRM-6765-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T04-F3800-FRM-3468-PART-VICY`MANYone row per repeated item

[TABLE]

`TX-P05-T05-F3800-TOT-CYGBC-OR-ESBC`MANYone row per repeated item

[TABLE]

`TX-P05-T06-F3800-GEN-BUS-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T07-F3800-FRM-8846-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T08-F3800-FRM-8936-PART-VCY`MANYone row per repeated item

[TABLE]

`TX-P05-T09-F3800-FRM-5884-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T10-F3800-FRM-3468-PART-VCY`MANYone row per repeated item

[TABLE]

`TX-P05-T11-F3800-FRM-8904-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T12-F3800-FRM-8586-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T13-F3800-FRM-8835-PART-IICY`MANYone row per repeated item

[TABLE]

`TX-P05-T14-F3800-FRM-8844-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T15-F3800-FRM-8911-PART-ICY`MANYone row per repeated item

[TABLE]

`TX-P05-T16-F3800-FRM-8994-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T17-F3800-FRM-6765-ESBCY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T18-F3800-FRM-6478-CY-SPCFD`MANYone row per repeated item

[TABLE]

`TX-P05-T19-F3800-FRM-8864-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T20-F3800-FRM-8932-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T21-F3800-FRM-3468-PART-IICY`MANYone row per repeated item

[TABLE]

`TX-P05-T22-F3800-FRM-3468-PART-IIICY`MANYone row per repeated item

[TABLE]

`TX-P05-T23-F3800-FRM-3468-PART-IVCY`MANYone row per repeated item

[TABLE]

`TX-P05-T24-F3800-FRM-3468-PART-VIICY`MANYone row per repeated item

[TABLE]

`TX-P05-T25-F3800-FRM-7207-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T26-F3800-FRM-7210-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T27-F3800-FRM-7211-PART-IICY`MANYone row per repeated item

[TABLE]

`TX-P05-T28-F3800-FRM-7213-PART-ICY`MANYone row per repeated item

[TABLE]

`TX-P05-T29-F3800-FRM-7213-PART-IICY`MANYone row per repeated item

[TABLE]

`TX-P05-T30-F3800-FRM-7218-PART-IICY`MANYone row per repeated item

[TABLE]

`TX-P05-T31-F3800-FRM-8820-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T32-F3800-FRM-8826-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T33-F3800-FRM-8830-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T34-F3800-FRM-8835-PART-IICY`MANYone row per repeated item

[TABLE]

`TX-P05-T35-F3800-FRM-8864-SAFCY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T36-F3800-FRM-8874-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T37-F3800-FRM-8881-PART-ICY`MANYone row per repeated item

[TABLE]

`TX-P05-T38-F3800-FRM-8881-PART-IICY`MANYone row per repeated item

[TABLE]

`TX-P05-T39-F3800-FRM-8881-PART-IIICY`MANYone row per repeated item

[TABLE]

`TX-P05-T40-F3800-FRM-8882-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T41-F3800-FRM-8896-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T42-F3800-FRM-8900-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T43-F3800-FRM-8906-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T44-F3800-FRM-8908-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T45-F3800-FRM-8933-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T46-F3800-FRM-8936-PART-IICY`MANYone row per repeated item

[TABLE]

`TX-P05-T47-F3800-FRM-8941-CY-AGGRGT`MANYone row per repeated item

[TABLE]

`TX-P05-T48-F3800-GEN-BUS-OTH-SPCFD`MANYone row per repeated item

[TABLE]

`TX-P05-T49-F3800-GEN-BUS-OTHER-CR`MANYone row per repeated item

[TABLE]

`TX-P05-T50-F3800-FRM-6765-CY-CYOV`MANYone row per repeated item

[TABLE]

`TX-P05-T51-F3800-FRM-8846-CY-SPCFD`MANYone row per repeated item

[TABLE]

`TX-P05-T52-F3800-CY-OTHER-SPCFD-CR`MANYone row per repeated item

[TABLE]

`TX-P05-T53-F3800-FRM-8910-CY-CYOV`MANYone row per repeated item

[TABLE]

`TX-P05-T54-F3800-FRM-6765-ESBCY-SPCFD`MANYone row per repeated item

[TABLE]

`TX-P05-T55-F3800-FRM-8882-CY-CYOV`MANYone row per repeated item

[TABLE]

`TX-P05-T56-F3800-FRM-8586-CY-SPCFD`MANYone row per repeated item

[TABLE]

`TX-P05-T57-F3800-FRM-8835-PART-IICY`MANYone row per repeated item

[TABLE]

`TX-P05-T58-F3800-FRM-8908-CY-CYOV`MANYone row per repeated item

[TABLE]

`TX-P05-T59-F3800-FRM-8844-CY-CYOV`MANYone row per repeated item

[TABLE]

`TX-P05-T60-F3800-FRM-5884-ACY-CFWD`MANYone row per repeated item

[TABLE]

`TX-P05-T61-F3800-FRM-5884-BCY-CFWD`MANYone row per repeated item

[TABLE]

`TX-P05-T62-F3800-FRM-5884-CY-SPCFD`MANYone row per repeated item

[TABLE]

`TX-P05-T63-F3800-FRM-8846-CY-CFWD`MANYone row per repeated item

[TABLE]

`TX-P05-T64-F3800-FRM-8994-CY-SPCFD`MANYone row per repeated item

[TABLE]

`TX-P05-T65-F3800-CY-CYOV-OTHER-BUS`MANYone row per repeated item

[TABLE]

`TX-P05-T66-F3800-CY-OTHER-SPCFD-CREDITS`MANYone row per repeated item

[TABLE]

`TX-P05-T67-F3800-FRM-8586-CY-CFWD`MANYone row per repeated item

[TABLE]

`TX-P05-T68-F3800-FRM-8830-CY-CYOV`MANYone row per repeated item

[TABLE]

`TX-P05-T69-F3800-CY-CFWD-ALLW-OTHER`MANYone row per repeated item

[TABLE]

`TX-P05-T70-F3800-FRM-8835-CY-SPCFD`MANYone row per repeated item

[TABLE]

`TX-P05-T71-F3800-FRM-5884-CY-CFWD`MANYone row per repeated item

[TABLE]

`TX-P05-T72-F3800-FRM-8845-CY-CFWD`MANYone row per repeated item

[TABLE]

`TX-P05-T73-F3800-FRM-3468-PART-III`MANYone row per repeated item

[TABLE]

`TX-P05-T74-F3800-FRM-8904-CY-CYOV`MANYone row per repeated item

[TABLE]

`TX-P05-T75-F3800-FRM-3468-PART-VICY`MANYone row per repeated item

[TABLE]

`TX-P05-T76-F3800-FRM-6478-CY-SPCFD`MANYone row per repeated item

[TABLE]

`TX-P05-T77-F3800-FRM-3468-VIICY-SPCFD`MANYone row per repeated item

[TABLE]

`TX-P05-T78-F3800-FRM-8864-BDSL-CY`MANYone row per repeated item

[TABLE]

`TX-P05-T79-F3800-FRM-8941-CY-SPCFD`MANYone row per repeated item

[TABLE]

`TX-P05-T80-F3800-FRM-7210-CY-CYOV`MANYone row per repeated item

[TABLE]

`TX-P05-T81-F3800-FRM-8884-CY-CFWD`MANYone row per repeated item

[TABLE]

`TX-P05-T82-F3800-FRM-8910-CY-CFWD`MANYone row per repeated item

[TABLE]

`TX-P05-T83-F3800-FRM-8911-PART-IICY`MANYone row per repeated item

[TABLE]

### Form 1041 Schedule I - Alternative Minimum Tax (trusts)

`TX-P06-T00-F1041-SCHEDULE-I`ONEone row per filing

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_06_ADJUSTED_TOTAL_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_ADJUSTED_TOTAL_INCOME.md "Validation page") | Adjusted Total Income Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-01 | numeric | 990-T | 1.3% |
| [`TX_06_INTEREST`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_INTEREST.md "Validation page") | Interest Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-02 | numeric | 990-T | \<0.1% |
| [`TX_06_TAXES`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_TAXES.md "Validation page") | Taxes Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-03 | numeric | 990-T | 0.1% |
| [`TX_06_TOTAL_REFUND_RECEIVED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_TOTAL_REFUND_RECEIVED.md "Validation page") | Total Refund Received Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-04 | numeric | 990-T | 0.1% |
| [`TX_06_DEPLETION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_DEPLETION.md "Validation page") | Depletion Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-05 | numeric | 990-T | \<0.1% |
| [`TX_06_NET_OPRTNG_LOSS_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_NET_OPRTNG_LOSS_DEDUCTION.md "Validation page") | Net Operating Loss Deduction Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-06 | numeric | 990-T | 0.3% |
| [`TX_06_EXEMPT_PRVT_ACTVTY_BONDS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_EXEMPT_PRVT_ACTVTY_BONDS.md "Validation page") | Exempt Private Activity Bonds Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-07 | numeric | 990-T | \<0.1% |
| [`TX_06_SECTION_1202_EXCLUSION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_SECTION_1202_EXCLUSION.md "Validation page") | Section 1202 Exclusion Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-08 | numeric | 990-T | \<0.1% |
| [`TX_06_INCENTIVE_STOCK_OPTIONS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_INCENTIVE_STOCK_OPTIONS.md "Validation page") | Incentive Stock Options Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-09 | numeric | 990-T | \<0.1% |
| [`TX_06_ESTATES_AND_TRUSTS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_ESTATES_AND_TRUSTS.md "Validation page") | Estates And Trusts Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-10 | numeric | 990-T | \<0.1% |
| [`TX_06_PROPERTY_DISPOSITION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_PROPERTY_DISPOSITION.md "Validation page") | Property Disposition Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-11 | numeric | 990-T | 0.1% |
| [`TX_06_DEPRECIATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_DEPRECIATION.md "Validation page") | Depreciation Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-12 | numeric | 990-T | 0.1% |
| [`TX_06_PASSIVE_ACTIVITY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_PASSIVE_ACTIVITY.md "Validation page") | Passive Activity Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-13 | numeric | 990-T | 0.8% |
| [`TX_06_LOSS_LIMITATION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_LOSS_LIMITATION.md "Validation page") | Losses Limitation Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-14 | numeric | 990-T | \<0.1% |
| [`TX_06_CIRCULATION_COST`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_CIRCULATION_COST.md "Validation page") | Circulation Costs Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-15 | numeric | 990-T | \<0.1% |
| [`TX_06_LONG_TERM_CONTRACT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_LONG_TERM_CONTRACT.md "Validation page") | Long Term Contract Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-16 | numeric | 990-T | \<0.1% |
| [`TX_06_MINING_COSTS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_MINING_COSTS.md "Validation page") | Mining Costs Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-17 | numeric | 990-T | \<0.1% |
| [`TX_06_RESEARCH_EXPERIMENTAL_COST`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_RESEARCH_EXPERIMENTAL_COST.md "Validation page") | Research Experimental Costs Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-18 | numeric | 990-T | \<0.1% |
| [`TX_06_INSTALLMENT_SALE_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_INSTALLMENT_SALE_INCOME.md "Validation page") | Installment Sale Income Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-19 | numeric | 990-T | 0.1% |
| [`TX_06_INTANGIBLE_DRILLING_COST`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_INTANGIBLE_DRILLING_COST.md "Validation page") | Intangible Drilling Costs Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-20 | numeric | 990-T | \<0.1% |
| [`TX_06_RELATED_ADJUSTMENT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_RELATED_ADJUSTMENT.md "Validation page") | Related Adjustments Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-21 | numeric | 990-T | 0.3% |
| [`TX_06_ALT_TAX_NET_OPRTNG_LSS_DED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_ALT_TAX_NET_OPRTNG_LSS_DED.md "Validation page") | Alternative Tax Net Operating Loss Deduction Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-22 | numeric | 990-T | 0.3% |
| [`TX_06_ADJ_ALTRNTV_MIN_TXBL_INC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_ADJ_ALTRNTV_MIN_TXBL_INC.md "Validation page") | Adjusted Alternative Minimum Taxable Income Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-23 | numeric | 990-T | 1.3% |
| [`TX_06_ESTATE_TAX_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_ESTATE_TAX_DEDUCTION.md "Validation page") | Estate Tax Deduction Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-25 | numeric | 990-T | \<0.1% |
| [`TX_06_INCOME_ESTATE_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_INCOME_ESTATE_DEDUCTION.md "Validation page") | Income And Estate Deduction Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-26 | numeric | 990-T | 0.2% |
| [`TX_06_ALTERNATIVE_MN_TXBL_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_ALTERNATIVE_MN_TXBL_INCOME.md "Validation page") | Alternative Minimum Taxable Income Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-27 | numeric | 990-T | 1.3% |
| [`TX_06_MODIFIED_ALT_MIN_TXBL_INCM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_MODIFIED_ALT_MIN_TXBL_INCM.md "Validation page") | Modified Alternative Minimum Taxable Income Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-28 | numeric | 990-T | 0.2% |
| [`TX_06_ADJUSTED_TX_EXMPT_INTEREST`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_ADJUSTED_TX_EXMPT_INTEREST.md "Validation page") | Adjusted Tax Exempt Interest Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-29 | numeric | 990-T | 0.1% |
| [`TX_06_TOTAL_NET_GAIN_OR_LOSS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_TOTAL_NET_GAIN_OR_LOSS.md "Validation page") | Total Net Gain Or Loss Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-30 | numeric | 990-T | 0.1% |
| [`TX_06_CAPITAL_GAIN_CRPS_CHARITY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_CAPITAL_GAIN_CRPS_CHARITY.md "Validation page") | Capital Gains Corpus Charity Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-31 | numeric | 990-T | \<0.1% |
| [`TX_06_CAPITAL_GN_PD_CHRTBL_PRPS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_CAPITAL_GN_PD_CHRTBL_PRPS.md "Validation page") | Capital Gains Paid For Charitable Purposes Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-32 | numeric | 990-T | \<0.1% |
| [`TX_06_CAP_GNS_CMPT_MNMM_TX_BASIS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_CAP_GNS_CMPT_MNMM_TX_BASIS.md "Validation page") | Capital Gains Computed Minimum Tax Basis Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-33 | numeric | 990-T | 0.2% |
| [`TX_06_CAP_LSS_CMPT_MNMM_TX_BASIS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_CAP_LSS_CMPT_MNMM_TX_BASIS.md "Validation page") | Capital Losses Computed Minimum Tax Basis Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-34 | numeric | 990-T | \<0.1% |
| [`TX_06_DSTRBTBL_NT_AMT_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_DSTRBTBL_NT_AMT_INCOME.md "Validation page") | Distributable Net AMT Income Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-35 | numeric | 990-T | 0.2% |
| [`TX_06_FIRST_TIER_DISTRIBUTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_FIRST_TIER_DISTRIBUTION.md "Validation page") | First Tier Distribution Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-36 | numeric | 990-T | \<0.1% |
| [`TX_06_SECOND_TIER_DISTRIBUTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_SECOND_TIER_DISTRIBUTION.md "Validation page") | Second Tier Distribution Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-37 | numeric | 990-T | \<0.1% |
| [`TX_06_TOTAL_DISTRIBUTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_TOTAL_DISTRIBUTION.md "Validation page") | Total Distribution Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-38 | numeric | 990-T | 0.1% |
| [`TX_06_TAX_EXEMPT_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_TAX_EXEMPT_INCOME.md "Validation page") | Tax Exempt Income Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-39 | numeric | 990-T | 0.1% |
| [`TX_06_TENTATIVE_INCM_DISTRI_DED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_TENTATIVE_INCM_DISTRI_DED.md "Validation page") | Tentative Income Distribution Deduction Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-40 | numeric | 990-T | 0.1% |
| [`TX_06_TNTTV_INCM_DSTR_INT_DED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_TNTTV_INCM_DSTR_INT_DED.md "Validation page") | Tentative Income Distribution Interest Deduction Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-41 | numeric | 990-T | 0.2% |
| [`TX_06_INCOME_DSTRBTN_DEDUCTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_INCOME_DSTRBTN_DEDUCTION.md "Validation page") | Income Distribution Deduction Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-42 | numeric | 990-T | 0.2% |
| [`TX_06_NET_SHR_ALT_MN_TXBL_INCOME`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_NET_SHR_ALT_MN_TXBL_INCOME.md "Validation page") | Net Share Alternative Mininum Taxable Income Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-46 | numeric | 990-T | 0.7% |
| [`TX_06_NT_ALT_MN_TXB_INC_X_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_NT_ALT_MN_TXB_INC_X_PCT.md "Validation page") | Net Share Alternative Mininum Taxable Income Times Percentage Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-47 | numeric | 990-T | 0.7% |
| [`TX_06_NET_EXEMPTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_NET_EXEMPTION.md "Validation page") | Net Exemption Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-48 | numeric | 990-T | 0.7% |
| [`TX_06_ESTATE_TRST_SHR_LSS_EXEMPT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_ESTATE_TRST_SHR_LSS_EXEMPT.md "Validation page") | Estate Or Trust Share Less Exemption Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-49 | numeric | 990-T | 1.1% |
| [`TX_06_MAXIMUM_CAPITAL_GAINS_NET`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_MAXIMUM_CAPITAL_GAINS_NET.md "Validation page") | Maximum Capital Gains Or Net Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-50 | numeric | 990-T | 1.0% |
| [`TX_06_AMT_FOREIGN_TAX_CREDIT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_AMT_FOREIGN_TAX_CREDIT.md "Validation page") | AMT Foreign Tax Credit Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-51 | numeric | 990-T | \<0.1% |
| [`TX_06_TENTATIVE_ALTRNTV_MIN_TAX`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_TENTATIVE_ALTRNTV_MIN_TAX.md "Validation page") | Tentative Alternative Mininum Tax Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-52 | numeric | 990-T | 1.1% |
| [`TX_06_ADJUSTED_REGULAR_TAX`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_ADJUSTED_REGULAR_TAX.md "Validation page") | Adjusted Regular Tax Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-53 | numeric | 990-T | 1.0% |
| [`TX_06_ALTERNATIVE_MINIMUM_TAX`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_ALTERNATIVE_MINIMUM_TAX.md "Validation page") | Alternative Minimum Tax Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-54 | numeric | 990-T | 1.0% |
| [`TX_06_CAPITAL_GAINS_WORKSHEET`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_CAPITAL_GAINS_WORKSHEET.md "Validation page") | Capital Gains Worksheet Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-56 | numeric | 990-T | 0.7% |
| [`TX_06_UNRCPTRD_SCTN_1250_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_UNRCPTRD_SCTN_1250_GAIN.md "Validation page") | Unrecaptured Section 1250 Gains Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-57 | numeric | 990-T | \<0.1% |
| [`TX_06_SUM_PLS_UNRCPTRD_SECT_1250`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_SUM_PLS_UNRCPTRD_SECT_1250.md "Validation page") | Sum Plus Unrecaptured Section 1250 Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-58 | numeric | 990-T | 0.7% |
| [`TX_06_SMLLR_ALT_MN_TXBL_INC_SUM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_SMLLR_ALT_MN_TXBL_INC_SUM.md "Validation page") | Smaller Of Alternative Minimum Taxable Income Or Sum Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-59 | numeric | 990-T | 0.7% |
| [`TX_06_ADJ_ALT_MN_TXBL_INC_LSS_GN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_ADJ_ALT_MN_TXBL_INC_LSS_GN.md "Validation page") | Adjusted Alternative Minimum Taxable Income Less Gains Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-60 | numeric | 990-T | 0.4% |
| [`TX_06_NT_ALT_MN_TXB_INC_TMS_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_NT_ALT_MN_TXB_INC_TMS_PCT.md "Validation page") | Net Adjusted Alternative Minimum Taxable Income Times Percentage Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-61 | numeric | 990-T | 0.4% |
| [`TX_06_INCOME_ABV_THRSHLD_WORKSHT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_INCOME_ABV_THRSHLD_WORKSHT.md "Validation page") | Income Above Threshold Worksheet Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-63 | numeric | 990-T | 0.6% |
| [`TX_06_FS_AMT_LSS_INC_ABV_THRSHLD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_FS_AMT_LSS_INC_ABV_THRSHLD.md "Validation page") | From Schedule Amount Less Income Above Threshold Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-64 | numeric | 990-T | 0.7% |
| [`TX_06_SMLLR_ADJSTD_ALT_MIN_SCH_D`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_SMLLR_ADJSTD_ALT_MIN_SCH_D.md "Validation page") | Smaller Of Adjusted Alternative Minimum Tax Or Schedule D Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-65 | numeric | 990-T | 0.7% |
| [`TX_06_SMLLR_ABV_THRSHL_ALT_MN_GN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_SMLLR_ABV_THRSHL_ALT_MN_GN.md "Validation page") | Smaller Of Above Threshold Or Alternative Minimum Tax Gains Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-66 | numeric | 990-T | 0.5% |
| [`TX_06_SMLLR_NT_ADJ_ALT_MN_NT_GN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_SMLLR_NT_ADJ_ALT_MN_NT_GN.md "Validation page") | Smaller Of Net Adjusted Alternative Minimum Tax Or Net Gains Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-67 | numeric | 990-T | 0.7% |
| [`TX_06_APPLCB_CP_GNS_SCH_D_WRKSHT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_APPLCB_CP_GNS_SCH_D_WRKSHT.md "Validation page") | Applicable Capital Gains Or Schedule D Worksheet Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-70 | numeric | 990-T | 0.3% |
| [`TX_06_SUM_THRSHLD_APPLCBL_WRKSHT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_SUM_THRSHLD_APPLCBL_WRKSHT.md "Validation page") | Sum Threshold Applicable Capital Worksheet Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-71 | numeric | 990-T | 0.7% |
| [`TX_06_FLNG_THRSHLD_LSS_THSHLD_SM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_FLNG_THRSHLD_LSS_THSHLD_SM.md "Validation page") | Filing Threshold Less Threshold Sum Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-72 | numeric | 990-T | 0.5% |
| [`TX_06_SMLLR_ADJ_NET_GN_TXBL_INC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_SMLLR_ADJ_NET_GN_TXBL_INC.md "Validation page") | Smaller Of Adjusted Net Gain Or Taxable Income Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-73 | numeric | 990-T | 0.5% |
| [`TX_06_NT_ALT_MN_TXBL_INC_TMS_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_NT_ALT_MN_TXBL_INC_TMS_PCT.md "Validation page") | Net Alternative Minimum Taxable Income Times Percentage Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-74 | numeric | 990-T | 0.5% |
| [`TX_06_SUM_OF_SMLLR`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_SUM_OF_SMLLR.md "Validation page") | Sum Of Smaller Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-75 | numeric | 990-T | 0.5% |
| [`TX_06_EXCESS_OF_SUM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_EXCESS_OF_SUM.md "Validation page") | Excess Of Sum Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-76 | numeric | 990-T | 0.6% |
| [`TX_06_EXCESS_OF_SUM_TIMES_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_EXCESS_OF_SUM_TIMES_PCT.md "Validation page") | Excess of Sum Times Percentage Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-77 | numeric | 990-T | 0.6% |
| [`TX_06_TOTAL_NET`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_TOTAL_NET.md "Validation page") | Total Net Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-78 | numeric | 990-T | 0.1% |
| [`TX_06_NT_SMLLR_SCH_D_ADJ_NT_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_NT_SMLLR_SCH_D_ADJ_NT_GAIN.md "Validation page") | Net Smaller Of Schedule D Or Adjusted Net Gains Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-79 | numeric | 990-T | 0.1% |
| [`TX_06_NT_SCH_D_ADJ_NT_GN_TMS_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_NT_SCH_D_ADJ_NT_GN_TMS_PCT.md "Validation page") | Net Schedule D Or Adjusted Net Gains Times Percentage Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-80 | numeric | 990-T | 0.1% |
| [`TX_06_SUM_ALT_MN_TAX_PERCENTAGES`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_SUM_ALT_MN_TAX_PERCENTAGES.md "Validation page") | Sum Of Alternative Minimum Tax Percentages Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-81 | numeric | 990-T | 0.7% |
| [`TX_06_NT_MN_TXB_INC_TMS_FS_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_NT_MN_TXB_INC_TMS_FS_PCT.md "Validation page") | Net Alternative Minimum Taxable Income Times From Schedule Percentage Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-82 | numeric | 990-T | 0.7% |
| [`TX_06_TAX_ALTRNTV_MINIMUM_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_06_TAX_ALTRNTV_MINIMUM_GAIN.md "Validation page") | Tax On Alternative Minimum Gains Amount | F990-T-IRS1041SCHEDULEI-PART-06-LINE-83 | numeric | 990-T | 0.7% |

### Form 4626 - Alternative Minimum Tax (corporations)

`TX-P07-T00-F4626`ONEone row per filing

[TABLE]

### Form 4136 - Credit for Federal Tax Paid on Fuels

`TX-P08-T00-F4136`ONEone row per filing

[TABLE]

`TX-P08-T01-F4136-NONTAXABLE-USE-OF-UNDYED`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_08_NUUD_GALLONS_QTY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NUUD_GALLONS_QTY.md "Validation page") | \(c\) | F990-T-IRS4136-PART-08 | text | 990-T | 0.2% |
| [`TX_08_NUUD_NNTXBL_USE_FL_TYPE_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NUUD_NNTXBL_USE_FL_TYPE_CD.md "Validation page") | \(a\) | F990-T-IRS4136-PART-08 | text | 990-T | 0.2% |

`TX-P08-T02-F4136-OTHER-NONTAXABLE-USE-OF`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_08_ONUG_GALLONS_QTY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_ONUG_GALLONS_QTY.md "Validation page") | \(c\) | F990-T-IRS4136-PART-08 | text | 990-T | 0.2% |
| [`TX_08_ONUG_NNTXBL_USE_FL_TYPE_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_ONUG_NNTXBL_USE_FL_TYPE_CD.md "Validation page") | \(a\) | F990-T-IRS4136-PART-08 | text | 990-T | 0.2% |

`TX-P08-T03-F4136-AVIATION-NONTX-USE-GAS`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_08_ANUGGQ_GALLONS_QTY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_ANUGGQ_GALLONS_QTY.md "Validation page") | \(c\) | F990-T-IRS4136-PART-08 | text | 990-T | \<0.1% |
| [`TX_08_ANUGGQ_NNTXBL_US_FL_TYP_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_ANUGGQ_NNTXBL_US_FL_TYP_CD.md "Validation page") | \(a\) | F990-T-IRS4136-PART-08 | text | 990-T | \<0.1% |

`TX-P08-T04-F4136-NON-TX-KRSN-USED`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_08_NTKT2_NNTXBL_US_FL_TYP_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NTKT2_NNTXBL_US_FL_TYP_CD.md "Validation page") | \(a\) | F990-T-IRS4136-PART-08 | text | 990-T | \<0.1% |
| [`TX_08_NTKUAT2_GALLONS_QTY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NTKUAT2_GALLONS_QTY.md "Validation page") | \(c\) | F990-T-IRS4136-PART-08 | text | 990-T | \<0.1% |

`TX-P08-T05-F4136-NON-TX-KRSN-USED`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_08_NTKT2_NNTXB_US_FL_TYP_CD_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NTKT2_NNTXB_US_FL_TYP_CD_2.md "Validation page") | \(a\) | F990-T-IRS4136-PART-08 | text | 990-T | \<0.1% |
| [`TX_08_NTKUAT2_GALLONS_QTY_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NTKUAT2_GALLONS_QTY_2.md "Validation page") | \(c\) | F990-T-IRS4136-PART-08 | text | 990-T | \<0.1% |

`TX-P08-T06-F4136-NONTX-LIQUIFIED-PETROLEUM-GAS`MANYone row per repeated
item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_08_NLPG_GALLONS_QTY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NLPG_GALLONS_QTY.md "Validation page") | \(c\) | F990-T-IRS4136-PART-08 | text | 990-T | \<0.1% |
| [`TX_08_NLPG_NNTXBL_USE_FL_TYPE_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NLPG_NNTXBL_USE_FL_TYPE_CD.md "Validation page") | \(a\) | F990-T-IRS4136-PART-08 | text | 990-T | \<0.1% |

`TX-P08-T07-F4136-NONTAXABLE-USE-OF-UNDYED`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_08_NUUK_GALLONS_QTY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NUUK_GALLONS_QTY.md "Validation page") | \(c\) | F990-T-IRS4136-PART-08 | text | 990-T |  |
| [`TX_08_NUUK_NNTXBL_USE_FL_TYPE_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NUUK_NNTXBL_USE_FL_TYPE_CD.md "Validation page") | \(a\) | F990-T-IRS4136-PART-08 | text | 990-T |  |

`TX-P08-T08-F4136-NONTX-COMPRESSED-NATURAL-GAS`MANYone row per repeated
item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_08_NCNG_GALLONS_QTY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NCNG_GALLONS_QTY.md "Validation page") | \(c\) | F990-T-IRS4136-PART-08 | text | 990-T |  |
| [`TX_08_NCNG_NNTXBL_USE_FL_TYPE_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NCNG_NNTXBL_USE_FL_TYPE_CD.md "Validation page") | \(a\) | F990-T-IRS4136-PART-08 | text | 990-T |  |

`TX-P08-T09-F4136-NONTX-LIQUEFIED-NATURAL-GAS`MANYone row per repeated
item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_08_NLNG_GALLONS_QTY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NLNG_GALLONS_QTY.md "Validation page") | \(c\) | F990-T-IRS4136-PART-08 | text | 990-T |  |
| [`TX_08_NLNG_NNTXBL_USE_FL_TYPE_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NLNG_NNTXBL_USE_FL_TYPE_CD.md "Validation page") | \(a\) | F990-T-IRS4136-PART-08 | text | 990-T |  |

`TX-P08-T10-F4136-NONTX-LIQUIFIED-HYDROGEN`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_08_NLH_GALLONS_QTY`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NLH_GALLONS_QTY.md "Validation page") | \(c\) | F990-T-IRS4136-PART-08 | text | 990-T |  |
| [`TX_08_NLH_NNTXBL_USE_FL_TYPE_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_08_NLH_NNTXBL_USE_FL_TYPE_CD.md "Validation page") | \(a\) | F990-T-IRS4136-PART-08 | text | 990-T |  |

### Form 8801 - Credit for Prior Year Minimum Tax (individuals, estates and trusts)

`TX-P09-T00-F8801`ONEone row per filing

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_09_NET_MIN_TAX_TXBL_INCM_LOSS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NET_MIN_TAX_TXBL_INCM_LOSS.md "Validation page") | Net Minimum Tax Taxable Income Loss Amount | F990-T-IRS8801-PART-09-LINE-01 | numeric | 990-T | \<0.1% |
| [`TX_09_NET_MIN_TAX_EXCLSN_ITEMS_2`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NET_MIN_TAX_EXCLSN_ITEMS_2.md "Validation page") | Net Minimum Tax Exclusion Items Amount | F990-T-IRS8801-PART-09-LINE-02 | numeric | 990-T | \<0.1% |
| [`TX_09_MIN_TX_CRDT_NT_OPR_LSS_DED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_MIN_TX_CRDT_NT_OPR_LSS_DED.md "Validation page") | Minimum Tax Credit Net Operating Loss Deduction Amount | F990-T-IRS8801-PART-09-LINE-03 | numeric | 990-T | \<0.1% |
| [`TX_09_SUM_MIN_TAX_CRDT_LOSS_DED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_SUM_MIN_TAX_CRDT_LOSS_DED.md "Validation page") | Summary Minimum Tax Credit Loss And Deduction Amount | F990-T-IRS8801-PART-09-LINE-04 | numeric | 990-T | 0.3% |
| [`TX_09_MIN_TAX_CREDIT_EXEMPTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_MIN_TAX_CREDIT_EXEMPTION.md "Validation page") | Minimum Tax Credit Exemption Amount | F990-T-IRS8801-PART-09-LINE-05 | numeric | 990-T | 0.3% |
| [`TX_09_MIN_TAX_CREDIT_PHASE_OUT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_MIN_TAX_CREDIT_PHASE_OUT.md "Validation page") | Minimum Tax Credit Phase Output Amount | F990-T-IRS8801-PART-09-LINE-06 | numeric | 990-T | 0.3% |
| [`TX_09_NET_MIN_TAX_CR_MNS_PHS_OUT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NET_MIN_TAX_CR_MNS_PHS_OUT.md "Validation page") | Net Minimum Tax Credit Minus Phase Output Amount | F990-T-IRS8801-PART-09-LINE-07 | numeric | 990-T | 0.3% |
| [`TX_09_NET_MIN_TAX_CR_TMS_DECIMAL`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NET_MIN_TAX_CR_TMS_DECIMAL.md "Validation page") | Net Minimum Tax Credit Times Decimal Amount | F990-T-IRS8801-PART-09-LINE-08 | numeric | 990-T | 0.1% |
| [`TX_09_NET_MIN_TAX_MNS_EXEMPTION`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NET_MIN_TAX_MNS_EXEMPTION.md "Validation page") | Net Minimum Tax Minus Exemption Amount | F990-T-IRS8801-PART-09-LINE-09 | numeric | 990-T | 0.3% |
| [`TX_09_NET_MIN_TAX_LESS_LOSS_DED`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NET_MIN_TAX_LESS_LOSS_DED.md "Validation page") | Net Minimum Tax Lesser Loss And Deduction Amount | F990-T-IRS8801-PART-09-LINE-10 | numeric | 990-T | 0.3% |
| [`TX_09_NET_MIN_TAX_TIMES_TAX_RATE`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NET_MIN_TAX_TIMES_TAX_RATE.md "Validation page") | Net Minimum Tax Times Tax Rate Amount | F990-T-IRS8801-PART-09-LINE-11 | numeric | 990-T | 0.1% |
| [`TX_09_TENTATIVE_MN_TX_EXCL_ITEMS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_TENTATIVE_MN_TX_EXCL_ITEMS.md "Validation page") | Tentative Minimum Tax On Exclusion Items Amount | F990-T-IRS8801-PART-09-LINE-13 | numeric | 990-T | 0.1% |
| [`TX_09_PY_MIN_TAX_APPLCBL_RTN_TAX`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_PY_MIN_TAX_APPLCBL_RTN_TAX.md "Validation page") | Processing Year Minimum Tax Applicable Retained Tax Amount | F990-T-IRS8801-PART-09-LINE-14 | numeric | 990-T | 0.1% |
| [`TX_09_NET_MIN_TAX_EXCLSN_ITEMS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NET_MIN_TAX_EXCLSN_ITEMS.md "Validation page") | Net Minimum Tax On Exclusion Items Amount | F990-T-IRS8801-PART-09-LINE-15 | numeric | 990-T | 0.3% |
| [`TX_09_PY_ALTERNATIVE_MINIMUM_TAX`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_PY_ALTERNATIVE_MINIMUM_TAX.md "Validation page") | Processing Year Alternative Minimum Tax Amount | F990-T-IRS8801-PART-09-LINE-16 | numeric | 990-T | 0.1% |
| [`TX_09_NET_ALTRNTV_MINIMUM_TAX`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NET_ALTRNTV_MINIMUM_TAX.md "Validation page") | Net Alternative Minimum Tax Amount | F990-T-IRS8801-PART-09-LINE-18 | numeric | 990-T | 0.1% |
| [`TX_09_AMT_PRR_YEAR_CARRYFORWARD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_AMT_PRR_YEAR_CARRYFORWARD.md "Validation page") | AMT Prior Year Carryforward Amount | F990-T-IRS8801-PART-09-LINE-19 | numeric | 990-T | 0.2% |
| [`TX_09_AMT_CRRYFRWRD_PLS_NEGATIVE`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_AMT_CRRYFRWRD_PLS_NEGATIVE.md "Validation page") | AMT Carryforward Plus Negative Amount | F990-T-IRS8801-PART-09-LINE-21 | numeric | 990-T | 0.3% |
| [`TX_09_CY_RG_TAX_LB_MNS_ALLWBL_CR`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_CY_RG_TAX_LB_MNS_ALLWBL_CR.md "Validation page") | Current Year Regulation Tax Liability Minus Allowable Credit Amount | F990-T-IRS8801-PART-09-LINE-22 | numeric | 990-T | 0.2% |
| [`TX_09_CY_TENTATIVE_MINIMUM_TAX`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_CY_TENTATIVE_MINIMUM_TAX.md "Validation page") | Current Year Tentative Minimum Tax Amount | F990-T-IRS8801-PART-09-LINE-23 | numeric | 990-T | 0.1% |
| [`TX_09_TENT_MN_TX_MNS_RG_TAX_LIAB`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_TENT_MN_TX_MNS_RG_TAX_LIAB.md "Validation page") | Tentative Minimum Tax Minus Regulation Tax Liability Amount | F990-T-IRS8801-PART-09-LINE-24 | numeric | 990-T | 0.3% |
| [`TX_09_MIN_AMT_CR`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_MIN_AMT_CR.md "Validation page") | Minimum AMT Credit Amount | F990-T-IRS8801-PART-09-LINE-25 | numeric | 990-T | 0.1% |
| [`TX_09_AMT_CR_CRRYFRWRD_NEXT_YEAR`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_AMT_CR_CRRYFRWRD_NEXT_YEAR.md "Validation page") | AMT Credit Carryforward To Next Year Amount | F990-T-IRS8801-PART-09-LINE-26 | numeric | 990-T | 0.3% |
| [`TX_09_NET_MIN_TAX_LSS_DEDUCTIONS`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NET_MIN_TAX_LSS_DEDUCTIONS.md "Validation page") | Net Minimum Tax Less Deductions Amount | F990-T-IRS8801-PART-09-LINE-27 | numeric | 990-T | 0.1% |
| [`TX_09_PY_MN_TAX_APPLCBL_CAP_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_PY_MN_TAX_APPLCBL_CAP_GAIN.md "Validation page") | Processing Year Minimum Tax Applicable Capitalized Gain Amount | F990-T-IRS8801-PART-09-LINE-28 | numeric | 990-T | 0.1% |
| [`TX_09_PY_UNRCPTRD_S_1250_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_PY_UNRCPTRD_S_1250_GAIN.md "Validation page") | Processing Year Unrecaptured Section 1250 Gain Amount | F990-T-IRS8801-PART-09-LINE-29 | numeric | 990-T | \<0.1% |
| [`TX_09_SMALLER_PY_SCH_D_GN_WRKSHT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_SMALLER_PY_SCH_D_GN_WRKSHT.md "Validation page") | Smaller Processing Year Schedule D Gain Or Worksheet Amount | F990-T-IRS8801-PART-09-LINE-30 | numeric | 990-T | 0.1% |
| [`TX_09_SMALLER_NET_AMT_OR_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_SMALLER_NET_AMT_OR_GAIN.md "Validation page") | Smaller Net AMT Or Gain Amount | F990-T-IRS8801-PART-09-LINE-31 | numeric | 990-T | 0.1% |
| [`TX_09_AMT_LESS_SMALLER_TAX_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_AMT_LESS_SMALLER_TAX_GAIN.md "Validation page") | AMT Less Smaller Of Tax Or Gain Amount | F990-T-IRS8801-PART-09-LINE-32 | numeric | 990-T | \<0.1% |
| [`TX_09_NT_ADJ_AMT_TXB_INC_TMS_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NT_ADJ_AMT_TXB_INC_TMS_PCT.md "Validation page") | Net Adjustment AMT Taxable Incorporated Times Percentage Amount | F990-T-IRS8801-PART-09-LINE-33 | numeric | 990-T | \<0.1% |
| [`TX_09_MAX_CAP_GNS_APPLCBL_LIMIT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_MAX_CAP_GNS_APPLCBL_LIMIT.md "Validation page") | Maximum Capitalized Gains Applicable Limit Amount | F990-T-IRS8801-PART-09-LINE-34 | numeric | 990-T | 0.2% |
| [`TX_09_AMT_PRR_YEAR_APPLCBL_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_AMT_PRR_YEAR_APPLCBL_GAIN.md "Validation page") | AMT Prior Year Applicable Gain Amount | F990-T-IRS8801-PART-09-LINE-35 | numeric | 990-T | 0.1% |
| [`TX_09_MX_CP_GN_MNS_APPLCBL_LIMIT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_MX_CP_GN_MNS_APPLCBL_LIMIT.md "Validation page") | Maximum Capitalized Gain Minus Applicable Limit Amount | F990-T-IRS8801-PART-09-LINE-36 | numeric | 990-T | 0.1% |
| [`TX_09_SMLLR_NT_MN_TX_APPLCBL_GN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_SMLLR_NT_MN_TX_APPLCBL_GN.md "Validation page") | Smaller Net Minimum Tax Or Applicable Gain Amount | F990-T-IRS8801-PART-09-LINE-37 | numeric | 990-T | 0.1% |
| [`TX_09_SMALLER_CLCLTD_NET_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_SMALLER_CLCLTD_NET_GAIN.md "Validation page") | Smaller Calculated Net Or Gain Amount | F990-T-IRS8801-PART-09-LINE-38 | numeric | 990-T | 0.1% |
| [`TX_09_GAIN_MINUS_SMALLER_NET`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_GAIN_MINUS_SMALLER_NET.md "Validation page") | Gain Minus Smaller Net Amount | F990-T-IRS8801-PART-09-LINE-39 | numeric | 990-T | 0.1% |
| [`TX_09_FILING_THRESHOLD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_FILING_THRESHOLD.md "Validation page") | Filing Threshold Amount | F990-T-IRS8801-PART-09-LINE-40 | numeric | 990-T | 0.2% |
| [`TX_09_APPLCB_CP_GNS_SCH_D_WRKSHT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_APPLCB_CP_GNS_SCH_D_WRKSHT.md "Validation page") | Applicable Capital Gains or Schedule D Worksheet Amount | F990-T-IRS8801-PART-09-LINE-42 | numeric | 990-T | 0.1% |
| [`TX_09_SUM_THRSHLD_APPLCBL_WRKSHT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_SUM_THRSHLD_APPLCBL_WRKSHT.md "Validation page") | Summary Threshold Applicable Worksheet Amount | F990-T-IRS8801-PART-09-LINE-43 | numeric | 990-T | 0.2% |
| [`TX_09_FLNG_THRSHLD_LSS_THSHLD_SM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_FLNG_THRSHLD_LSS_THSHLD_SM.md "Validation page") | Filing Threshold Less Threshold Summary Amount | F990-T-IRS8801-PART-09-LINE-44 | numeric | 990-T | 0.1% |
| [`TX_09_SMLLR_ADJ_NET_GN_TXBL_INC`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_SMLLR_ADJ_NET_GN_TXBL_INC.md "Validation page") | Smaller Adjusted Net Gain or Taxable Income Amount | F990-T-IRS8801-PART-09-LINE-45 | numeric | 990-T | 0.1% |
| [`TX_09_NT_ALT_MN_TXBL_INC_TMS_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NT_ALT_MN_TXBL_INC_TMS_PCT.md "Validation page") | Net Alternative Minimum Taxable Incorporated Times Percentage Amount | F990-T-IRS8801-PART-09-LINE-46 | numeric | 990-T | 0.1% |
| [`TX_09_SUM_OF_SMLLR`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_SUM_OF_SMLLR.md "Validation page") | Summary of Smaller Amount | F990-T-IRS8801-PART-09-LINE-47 | numeric | 990-T | 0.1% |
| [`TX_09_EXCESS_OF_SUM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_EXCESS_OF_SUM.md "Validation page") | Excess of Summary Amount | F990-T-IRS8801-PART-09-LINE-48 | numeric | 990-T | 0.1% |
| [`TX_09_EXCESS_OF_SUM_TIMES_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_EXCESS_OF_SUM_TIMES_PCT.md "Validation page") | Excess of Summary Times Percentage Amount | F990-T-IRS8801-PART-09-LINE-49 | numeric | 990-T | 0.1% |
| [`TX_09_TOTAL_NET`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_TOTAL_NET.md "Validation page") | Total Net Amount | F990-T-IRS8801-PART-09-LINE-50 | numeric | 990-T | \<0.1% |
| [`TX_09_NT_SMLLR_SCH_D_ADJ_NT_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NT_SMLLR_SCH_D_ADJ_NT_GAIN.md "Validation page") | Net Smaller Schedule D or Adjusted Net Gain Amount | F990-T-IRS8801-PART-09-LINE-51 | numeric | 990-T |  |
| [`TX_09_NT_SCH_D_ADJ_NT_GN_TMS_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NT_SCH_D_ADJ_NT_GN_TMS_PCT.md "Validation page") | Net Schedule D or Adjusted Net Gain Times Percentage Amount | F990-T-IRS8801-PART-09-LINE-52 | numeric | 990-T |  |
| [`TX_09_SUM_ALT_MN_TAX_PERCENTAGES`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_SUM_ALT_MN_TAX_PERCENTAGES.md "Validation page") | Summary of Alternative Tax Percentage Amount | F990-T-IRS8801-PART-09-LINE-53 | numeric | 990-T | 0.1% |
| [`TX_09_NT_MN_TXB_INC_TMS_FS_PCT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_NT_MN_TXB_INC_TMS_FS_PCT.md "Validation page") | Net Alternative Minimum Taxable Incorporated Times Percentage Amount | F990-T-IRS8801-PART-09-LINE-54 | numeric | 990-T | 0.1% |
| [`TX_09_TAX_ALTRNTV_MINIMUM_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_09_TAX_ALTRNTV_MINIMUM_GAIN.md "Validation page") | Tax on Alternative Minimum Gain Amount | F990-T-IRS8801-PART-09-LINE-55 | numeric | 990-T | 0.1% |

### Form 8827 - Credit for Prior Year Minimum Tax (corporations)

`TX-P10-T00-F8827`ONEone row per filing

[TABLE]

### Form 2439 - Notice to Shareholder of Undistributed Long-Term Capital Gains

`TX-P11-T01-F2439`MANYone row per repeated item

| Variable | Description | Location | Type | Scope | % Reporting |
|:---|:---|:---|:---|:---|:---|
| [`TX_11_RICRITN_BSNSS_NM_LN_1_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_RICRITN_BSNSS_NM_LN_1_TXT.md "Validation page") | Business name line 1 | F990-T-IRS2439-PART-11 | text | 990-T | 0.1% |
| [`TX_11_RICRITN_BSNSS_NM_LN_2_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_RICRITN_BSNSS_NM_LN_2_TXT.md "Validation page") | Business name line 2 | F990-T-IRS2439-PART-11 | text | 990-T | \<0.1% |
| [`TX_11_RIC_OR_REITEIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_RIC_OR_REITEIN.md "Validation page") | Regulated investment company or real estate investment trust's identification number | F990-T-IRS2439-PART-11 | text | 990-T | 0.1% |
| [`TX_11_RRA_ADDRESS_LINE_1_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_RRA_ADDRESS_LINE_1_TXT.md "Validation page") | Address line 1 | F990-T-IRS2439-PART-11 | text | 990-T | 0.1% |
| [`TX_11_RRA_ADDRESS_LINE_2_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_RRA_ADDRESS_LINE_2_TXT.md "Validation page") | Address line 2 | F990-T-IRS2439-PART-11 | text | 990-T | \<0.1% |
| [`TX_11_RRA_CITY_NM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_RRA_CITY_NM.md "Validation page") | City | F990-T-IRS2439-PART-11 | text | 990-T | 0.1% |
| [`TX_11_RRA_STATE_ABBREVIATION_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_RRA_STATE_ABBREVIATION_CD.md "Validation page") | State | F990-T-IRS2439-PART-11 | text | 990-T | 0.1% |
| [`TX_11_RRA_ZIP_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_RRA_ZIP_CD.md "Validation page") | ZIP code | F990-T-IRS2439-PART-11 | text | 990-T | 0.1% |
| [`TX_11_SBN_BSNSS_NAME_LINE_1_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_SBN_BSNSS_NAME_LINE_1_TXT.md "Validation page") | Business name line 1 | F990-T-IRS2439-PART-11 | text | 990-T | 0.1% |
| [`TX_11_SBN_BSNSS_NAME_LINE_2_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_SBN_BSNSS_NAME_LINE_2_TXT.md "Validation page") | Business name line 2 | F990-T-IRS2439-PART-11 | text | 990-T | \<0.1% |
| [`TX_11_SHAREHOLDER_EIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_SHAREHOLDER_EIN.md "Validation page") | Shareholder EIN | F990-T-IRS2439-PART-11 | text | 990-T | 0.1% |
| [`TX_11_SHAREHOLDER_PERSON_NM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_SHAREHOLDER_PERSON_NM.md "Validation page") | Shareholder person name | F990-T-IRS2439-PART-11 | text | 990-T |  |
| [`TX_11_SHAREHOLDER_SSN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_SHAREHOLDER_SSN.md "Validation page") | Shareholder's SSN | F990-T-IRS2439-PART-11 | text | 990-T |  |
| [`TX_11_SUA_ADDRESS_LINE_1_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_SUA_ADDRESS_LINE_1_TXT.md "Validation page") | Address line 1 | F990-T-IRS2439-PART-11 | text | 990-T | 0.1% |
| [`TX_11_SUA_ADDRESS_LINE_2_TXT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_SUA_ADDRESS_LINE_2_TXT.md "Validation page") | Address line 2 | F990-T-IRS2439-PART-11 | text | 990-T | \<0.1% |
| [`TX_11_SUA_CITY_NM`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_SUA_CITY_NM.md "Validation page") | City | F990-T-IRS2439-PART-11 | text | 990-T | 0.1% |
| [`TX_11_SUA_STATE_ABBREVIATION_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_SUA_STATE_ABBREVIATION_CD.md "Validation page") | State | F990-T-IRS2439-PART-11 | text | 990-T | 0.1% |
| [`TX_11_SUA_ZIP_CD`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_SUA_ZIP_CD.md "Validation page") | ZIP code | F990-T-IRS2439-PART-11 | text | 990-T | 0.1% |
| [`TX_11_TAX_PERIOD_BEGIN_DT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_TAX_PERIOD_BEGIN_DT.md "Validation page") | Tax period begin date | F990-T-IRS2439-PART-11 | date | 990-T | \<0.1% |
| [`TX_11_TAX_PERIOD_END_DT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_TAX_PERIOD_END_DT.md "Validation page") | Tax period end date | F990-T-IRS2439-PART-11 | date | 990-T | \<0.1% |
| [`TX_11_TOTAL_UNDSTRBTD_LT_CP_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_TOTAL_UNDSTRBTD_LT_CP_GAIN.md "Validation page") | Total undistributed long-term capital gains | F990-T-IRS2439-PART-11-LINE-01A | numeric | 990-T | 0.1% |
| [`TX_11_UNRCPTRD_SCTN_1250_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_UNRCPTRD_SCTN_1250_GAIN.md "Validation page") | Unrecaptured sec. 1250 gain | F990-T-IRS2439-PART-11-LINE-01B | numeric | 990-T | \<0.1% |
| [`TX_11_CAPITAL_GAIN_SECT_1202`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_CAPITAL_GAIN_SECT_1202.md "Validation page") | Section 1202 gain | F990-T-IRS2439-PART-11-LINE-01C | numeric | 990-T | \<0.1% |
| [`TX_11_COLLECTIBLES_28_PRCNT_GAIN`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_COLLECTIBLES_28_PRCNT_GAIN.md "Validation page") | Collectibles 28% gain | F990-T-IRS2439-PART-11-LINE-01D | numeric | 990-T | \<0.1% |
| [`TX_11_TAX_PAID_BY_RIC_OR_REIT`](https://nonprofit-open-data-collective.github.io/concordance990/variables/TX/TX_11_TAX_PAID_BY_RIC_OR_REIT.md "Validation page") | Tax paid by the regulated investment company or real estate investment trust on the box 1a gains | F990-T-IRS2439-PART-11-LINE-02 | numeric | 990-T | 0.1% |

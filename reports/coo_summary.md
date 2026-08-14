# COO Summary — Payments Analytics

## Executive Summary

### 1. Wallet activation improved strongly

30-day wallet activation increased from **49.5% in January 2025** to **88.9% in November 2025**, an improvement of approximately **39 percentage points**.

This indicates a substantial improvement in the conversion of newly created wallets into active payment users.

**Action:** Identify and replicate the onboarding practices associated with the strongest-performing cohorts.

---

### 2. Revenue grew substantially during 2025

Monthly net revenue increased strongly throughout 2025 across the major merchant segments.

Electronics and retail were among the largest revenue contributors, while all major segments showed substantial growth during the year.

**Action:** Continue monitoring segment-level revenue concentration and month-over-month changes to identify both growth opportunities and emerging concentration risks.

---

### 3. September giftcard activity requires Risk review

September showed an unusual increase in giftcard activity:

| Metric | August | September | Change |
|---|---:|---:|---:|
| Transactions | 445 | 722 | **+62%** |
| Average transaction | €162.59 | €199.34 | **+23%** |
| Maximum transaction | ~€299 | ~€500 | **Higher** |
| Decline rate | 13.48% | 9.28% | **Lower** |

There were **102 giftcard transactions ≥ €300**, representing approximately **€41.2k** of transaction value.

The decline rate did not increase, so the anomaly appears to be driven by **higher transaction volume and higher transaction values**, rather than an increase in failed payments.

**Risk action:** Review the merchants and high-value giftcard transactions associated with the September spike. This is a risk-review signal, not evidence of fraud.

---

## Key Recommendations

1. **Onboarding:** Investigate the practices behind the improvement in wallet activation and replicate successful approaches.
2. **Revenue:** Monitor merchant-segment revenue growth and concentration on a monthly basis.
3. **Risk:** Conduct targeted review of September giftcard merchants and high-value transactions.
4. **Data quality:** Continue monitoring duplicate transaction IDs and enforce uniqueness at the analytical fact-table level.

---

## Data Quality

The raw transaction data contained duplicate transaction IDs. These are deduplicated in the transaction fact model, and the resulting fact table is tested for uniqueness and non-null transaction IDs.

Final validation:

- `dbt run`: **6/6 models passed**
- `dbt test`: **3/3 tests passed**
- `dbt compile`: **successful**
- ---

## Data Caveats & Assumptions

- **Duplicate transaction IDs:** Duplicate transaction IDs are deduplicated in the transaction fact model so that the analytical fact table has one row per transaction.
- **Decline reasons:** Blank decline reasons are standardized to `NULL` during staging rather than treated as meaningful values.
- **Revenue definition:** Net revenue follows the challenge definition: authorized transaction value minus refunds and reversals.
- **Wallet activation:** A wallet is considered activated when it has at least one authorized transaction within 30 days of wallet creation.
- **September risk signal:** The increase in September Gift Card activity is treated as a risk-review signal, not evidence of fraud.
- **Source limitations:** The analysis is based on the supplied raw extracts and therefore reflects the available data period and source-data quality.
- **Confidence:** Confidence is high in the reported revenue trends, cohort calculations, and transaction-level validation after dbt testing. Further merchant-level investigation would be required to determine the cause of the September anomaly.
# Payments Analytics — dbt + DuckDB

End-to-end payments analytics project built with **dbt, DuckDB, SQL and Python**.

The project transforms raw payment, wallet and merchant data into a clean analytical layer and answers three business questions:

1. How has **monthly net revenue** developed throughout the year by merchant segment?
2. Is **30-day wallet activation** improving across monthly signup cohorts?
3. What unusual activity occurred in **September 2025** that Risk should investigate?

---

## Executive Summary

### 1. Wallet activation improved strongly

30-day wallet activation increased from **49.5% in January 2025** to **88.9% in November 2025**, an improvement of approximately **39 percentage points**.

This indicates a substantial improvement in the conversion of newly created wallets into active payment users.

**Business action:** Identify and replicate the onboarding practices associated with the strongest-performing cohorts.

### 2. Revenue grew substantially during 2025

Monthly net revenue increased strongly throughout 2025 across the major merchant segments.

Electronics and retail were among the largest revenue contributors, while all major segments showed substantial growth during the year.

**Business action:** Continue monitoring segment-level revenue growth and concentration to identify growth opportunities and emerging concentration risks.

### 3. September Gift Card activity requires Risk review

September showed an unusual increase in Gift Card activity:

| Metric | August | September | Change |
|---|---:|---:|---:|
| Transactions | 445 | 722 | **+62%** |
| Average transaction | €162.59 | €199.34 | **+23%** |
| Maximum transaction | ~€299 | ~€500 | **Higher** |
| Decline rate | 13.48% | 9.28% | **Lower** |

There were **102 Gift Card transactions ≥ €300**, representing approximately **€41.2k** of transaction value.

The decline rate did not increase, so the anomaly appears to be driven by **higher transaction volume and higher transaction values**, rather than an increase in failed payments.

**Risk action:** Review the merchants and high-value Gift Card transactions associated with the September spike. This is a risk-review signal, not evidence of fraud.

---

## Project Overview

The project implements a layered analytics workflow:

```text
Raw CSV Sources
      │
      ▼
Staging Layer
  ├── stg_transactions
  ├── stg_wallets
  └── stg_merchants
      │
      ▼
Analytical Marts
  ├── fct_transactions
  ├── agg_monthly_revenue
  └── agg_wallet_activation_cohorts
      │
      ▼
Business Analysis
  ├── Monthly Revenue
  ├── Wallet Activation Cohorts
  └── September Risk Investigation── packages.yml
├── .gitignore
└── README.md

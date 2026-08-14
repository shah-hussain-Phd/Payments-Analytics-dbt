# Payments Challenge — dbt Analytics Project

## Overview

This project builds a small analytics pipeline for payment, wallet, and merchant data using **dbt** and **DuckDB**.

The project transforms raw payment data into reliable analytical models and business-facing insights covering **commercial performance, wallet activation, transaction quality, and risk**.

The project contains:

- Staging models for transactions, wallets, and merchants
- A deduplicated transaction fact model
- Monthly net revenue by merchant segment
- 30-day wallet activation cohorts
- September 2025 risk investigation
- Data-quality tests
- Model and column documentation
- A COO-level business summary
- A monthly revenue visualization

---

## Project Structure

```text
dbt_starter/
├── analyses/
│   ├── monthly_revenue.sql
│   ├── wallet_activation_cohorts.sql
│   └── september_risk.sql
│
├── models/
│   ├── staging/
│   │   ├── _sources.yml
│   │   ├── stg_transactions.sql
│   │   ├── stg_wallets.sql
│   │   └── stg_merchants.sql
│   │
│   └── marts/
│       ├── schema.yml
│       ├── fct_transactions.sql
│       ├── agg_monthly_revenue.sql
│       └── agg_wallet_activation_cohorts.sql
│
├── reports/
│   ├── coo_summary.md
│   ├── monthly_revenue_trend.png
│   └── revenue_trend.py
│
├── seeds/
│   ├── raw_merchants.csv
│   ├── raw_transactions.csv
│   └── raw_wallets.csv
│
├── dbt_project.yml
├── packages.yml
├── .gitignore
└── README.md
import duckdb
import pandas as pd
import matplotlib.pyplot as plt
import matplotlib.dates as mdates
from matplotlib.ticker import FuncFormatter


# Connect to the dbt DuckDB database
con = duckdb.connect("dev.duckdb")


# Revenue data for the 2025 reporting period
query = """
select
    month,
    merchant_category,
    net_revenue
from main.agg_monthly_revenue
where month >= '2025-01-01'
  and month < '2026-01-01'
order by month, merchant_category
"""


df = con.execute(query).fetchdf()

df["month"] = pd.to_datetime(df["month"])


# Reshape for the time-series chart
pivot = df.pivot(
    index="month",
    columns="merchant_category",
    values="net_revenue"
)

# Format merchant segment names for presentation
pivot.columns = pivot.columns.str.title()
pivot = pivot.rename(columns={"Giftcard": "Gift Card"})


# Create chart
fig, ax = plt.subplots(figsize=(11, 6.5))

pivot.plot(
    ax=ax,
    marker="o",
    linewidth=2,
    markersize=5
)


# Titles and labels
ax.set_title(
    "Monthly Net Revenue by Merchant Segment",
    fontsize=16,
    fontweight="bold",
    pad=15
)

ax.set_xlabel("Month", fontsize=11)
ax.set_ylabel("Net Revenue (€)", fontsize=11)


# Format x-axis as Jan, Feb, ..., Dec
# Use the actual monthly observations as x-axis ticks
ax.set_xticks(pivot.index)
ax.set_xticklabels(
    pivot.index.strftime("%b"),
    rotation=0
)

# Format y-axis in compact thousands
ax.yaxis.set_major_formatter(
    FuncFormatter(lambda x, pos: f"€{x/1000:,.0f}k" if x != 0 else "€0")
)


# Grid and legend
ax.grid(True, alpha=0.25, axis="y")
ax.legend(
    title="Merchant Segment",
    loc="upper left",
    frameon=True
)


# Keep the chart clean
ax.spines["top"].set_visible(False)
ax.spines["right"].set_visible(False)

plt.tight_layout()


# Save final report figure
plt.savefig(
    "reports/monthly_revenue_trend.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
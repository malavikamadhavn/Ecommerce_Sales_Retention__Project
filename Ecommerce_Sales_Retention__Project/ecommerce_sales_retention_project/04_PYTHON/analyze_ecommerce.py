from pathlib import Path
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data"
VIS = ROOT / "visuals"
VIS.mkdir(exist_ok=True)

raw = pd.read_csv(DATA / "original_sales_data.csv")
print("Raw rows:", len(raw))
print("Missing values by column:\n", raw.isna().sum()[raw.isna().sum() > 0])

raw["Order_Date"] = pd.to_datetime(raw["Order_Date"], errors="coerce")
for col in ["Quantity", "Sales", "Discount", "Profit"]:
    raw[col] = pd.to_numeric(raw[col], errors="coerce")

clean = raw.dropna(subset=["Order_ID", "Order_Date", "Customer_ID", "Quantity", "Sales", "Profit"]).copy()
clean["State"] = clean["State"].fillna("Unknown")
before_dedup = len(clean)
clean = clean.drop_duplicates()
clean["Quantity"] = clean["Quantity"].astype(int)
clean["Discount"] = clean["Discount"].clip(0, 1)
clean["Order_Month"] = clean["Order_Date"].dt.to_period("M").astype(str)
clean["Profit_Margin"] = np.where(clean["Sales"] != 0, clean["Profit"] / clean["Sales"], np.nan)
clean.to_csv(DATA / "cleaned_sales_data.csv", index=False, date_format="%Y-%m-%d")

sales = clean["Sales"].sum()
profit = clean["Profit"].sum()
n_orders = clean["Order_ID"].nunique()
print(f"\nRows after cleaning: {len(clean):,} (removed {len(raw)-len(clean):,})")
print(f"Total sales: {sales:,.2f}")
print(f"Total profit: {profit:,.2f}")
print(f"Profit margin: {profit/sales:.2%}")
print(f"Orders: {n_orders:,}")
print(f"Average order value: {sales/n_orders:,.2f}")

monthly = clean.groupby("Order_Month", as_index=False).agg(Sales=("Sales","sum"), Profit=("Profit","sum"), Orders=("Order_ID","nunique"))
monthly["Profit_Margin"] = monthly["Profit"] / monthly["Sales"]
monthly.to_csv(DATA / "monthly_sales_summary.csv", index=False)

category = clean.groupby("Category", as_index=False).agg(Sales=("Sales","sum"), Profit=("Profit","sum"), Quantity=("Quantity","sum"), Orders=("Order_ID","nunique"))
category["Profit_Margin"] = category["Profit"] / category["Sales"]
category.to_csv(DATA / "category_performance.csv", index=False)

region = clean.groupby("Region", as_index=False).agg(Sales=("Sales","sum"), Profit=("Profit","sum"), Orders=("Order_ID","nunique"))
region["Profit_Margin"] = region["Profit"] / region["Sales"]
region.to_csv(DATA / "region_performance.csv", index=False)

product = clean.groupby(["Category","Product"], as_index=False).agg(Sales=("Sales","sum"), Profit=("Profit","sum"), Quantity=("Quantity","sum"), Orders=("Order_ID","nunique"))
product["Profit_Margin"] = product["Profit"] / product["Sales"]
product.sort_values("Profit").to_csv(DATA / "product_performance.csv", index=False)

customer = clean.groupby(["Customer_ID","Customer_Name"], as_index=False).agg(
    Sales=("Sales","sum"), Profit=("Profit","sum"), Orders=("Order_ID","nunique"),
    Last_Order_Date=("Order_Date","max"), First_Order_Date=("Order_Date","min"))
snapshot = clean["Order_Date"].max() + pd.Timedelta(days=1)
customer["Recency_Days"] = (snapshot - customer["Last_Order_Date"]).dt.days
customer["Customer_Tenure_Days"] = (customer["Last_Order_Date"] - customer["First_Order_Date"]).dt.days
customer["Average_Order_Value"] = customer["Sales"] / customer["Orders"]
customer["Engagement_Status"] = np.select(
    [customer["Recency_Days"] <= 90, customer["Recency_Days"] <= 180],
    ["Recently Active", "Needs Attention"], default="At Risk")
customer["Revenue_At_Risk_Estimate"] = np.where(
    customer["Engagement_Status"] == "At Risk", customer["Average_Order_Value"], 0).round(2)
customer.to_csv(DATA / "customer_retention_summary.csv", index=False, date_format="%Y-%m-%d")

# Charts
monthly["MonthDate"] = pd.to_datetime(monthly["Order_Month"] + "-01")
plt.figure(figsize=(10,5))
plt.plot(monthly["MonthDate"], monthly["Sales"], label="Sales")
plt.plot(monthly["MonthDate"], monthly["Profit"], label="Profit")
plt.title("Monthly Sales and Profit"); plt.xlabel("Month"); plt.ylabel("Amount"); plt.legend(); plt.tight_layout()
plt.savefig(VIS / "monthly_sales_profit.png", dpi=160); plt.close()

plt.figure(figsize=(8,5))
plt.bar(category["Category"], category["Profit"])
plt.title("Profit by Category"); plt.xlabel("Category"); plt.ylabel("Profit"); plt.tight_layout()
plt.savefig(VIS / "profit_by_category.png", dpi=160); plt.close()

plt.figure(figsize=(8,5))
plt.bar(region["Region"], region["Profit"])
plt.title("Profit by Region"); plt.xlabel("Region"); plt.ylabel("Profit"); plt.tight_layout()
plt.savefig(VIS / "profit_by_region.png", dpi=160); plt.close()

plt.figure(figsize=(8,5))
plt.scatter(clean["Discount"], clean["Profit_Margin"], alpha=.25)
plt.title("Discount vs Profit Margin"); plt.xlabel("Discount"); plt.ylabel("Profit margin"); plt.tight_layout()
plt.savefig(VIS / "discount_vs_margin.png", dpi=160); plt.close()

print("\nTop categories by profit:\n", category.sort_values("Profit", ascending=False).to_string(index=False))
print("\nLowest-profit products to investigate:\n", product.sort_values("Profit").head(5).to_string(index=False))
print("\nCustomer engagement counts:\n", customer["Engagement_Status"].value_counts().to_string())
print("\nNote: engagement labels are rule-based indicators, not churn predictions.")

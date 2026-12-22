# Power BI dashboard build guide

## Import
1. Open Power BI Desktop.
2. Select **Get data → Text/CSV**.
3. Import `data/cleaned_sales_data.csv` and `data/customer_retention_summary.csv`.
4. In Power Query, confirm `Order_Date`, `Last_Order_Date`, and `First_Order_Date` are Date types; Sales and Profit are Decimal Number; Quantity is Whole Number.
5. Add measures from `measures.dax`.

## Suggested one-page layout
- Header: **E-commerce Sales & Customer Health**
- KPI cards across the top: Total Sales, Total Profit, Profit Margin, Total Orders, Unique Customers, At Risk Customers.
- Left: monthly Sales and Profit line chart (`Order_Month` on axis).
- Middle: bar chart of Profit by Category.
- Right: bar chart of Profit by Region.
- Bottom left: scatter chart Discount vs Profit Margin.
- Bottom middle: table of 10 lowest-profit products with Sales, Profit and Profit Margin.
- Bottom right: customer engagement distribution and estimated revenue-at-risk KPI.

## Slicers
Add slicers for Order_Date, Region, Category, and Segment. For customer-level visuals, use fields from `customer_retention_summary`.

## Relationships
The order-line and customer-summary tables are at different grains. Do not directly join them on Customer_ID if you intend to sum order-line Sales alongside customer summary Sales in the same visual; this can double-count. Prefer:
- use `cleaned_sales_data` for sales/profit measures,
- use `customer_retention_summary` for customer counts and the revenue-at-risk estimate,
- create a separate Customers dimension with one row per Customer_ID if you need shared customer slicers.

## Design tips
Use consistent formatting, short titles, readable labels, and no more than 6–8 visuals on the first page. Format Sales/Profit as currency and margins as percentages. Add a tooltip or note that the dataset is simulated and customer risk is a rule-based flag, not a churn prediction.

## Dashboard quality check
- Check that cards update when a Region or Category slicer changes.
- Confirm Total Orders uses DISTINCTCOUNT(Order_ID), not row count.
- Verify profit margin is Total Profit / Total Sales, not the average of row-level margins.
- Check that customer counts are distinct.

# Data dictionary

## original_sales_data.csv and cleaned_sales_data.csv
| Column | Meaning |
|---|---|
| Order_ID | Unique order identifier; multiple rows may belong to one order |
| Order_Date | Date the order was placed |
| Customer_ID | Customer identifier |
| Customer_Name | Simulated customer name |
| Segment | Customer segment |
| Region | Broad sales region |
| State | State/province label |
| Category | Product category |
| Product | Product name |
| Quantity | Units in the order line |
| Sales | Order-line sales amount in INR-like units for this simulation |
| Discount | Discount fraction from 0 to 1 |
| Profit | Simulated order-line profit |
| Order_Month | YYYY-MM period derived from Order_Date |
| Profit_Margin | Profit divided by Sales; derived metric |

## customer_retention_summary.csv
| Column | Meaning |
|---|---|
| Customer_ID | Customer identifier |
| Customer_Name | Simulated customer name |
| Sales | Sum of customer sales |
| Profit | Sum of customer profit |
| Orders | Distinct orders for the customer |
| Last_Order_Date | Most recent order date |
| First_Order_Date | Earliest order date |
| Recency_Days | Days from last order to the analysis snapshot date |
| Customer_Tenure_Days | Days between first and last observed orders |
| Average_Order_Value | Customer sales divided by distinct order count |
| Engagement_Status | Rule-based status using 90/180-day recency thresholds |
| Revenue_At_Risk_Estimate | One customer average order value for each at-risk customer, otherwise zero |

The data is simulated. Customer names and IDs are fictional.

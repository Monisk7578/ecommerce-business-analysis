# Power BI dashboard build guide
1. Open Power BI Desktop → Get Data → Text/CSV → orders.csv → Transform Data.
2. Set order_id, category, payment_status, order_status and reason fields to Text. Set order_amount to Decimal Number. Set all timestamps to Date/Time. Blank timestamps must remain null. Click Close & Apply. Rename the table `orders` if needed.
3. Use Modeling → New measure to add each DAX measure separately:
```dax
Total Orders = COUNTROWS(orders)
Cancelled Orders = CALCULATE([Total Orders], orders[order_status] = "Cancelled")
Cancellation Rate = DIVIDE([Cancelled Orders], [Total Orders])
Avg Fulfillment Hours = AVERAGEX(FILTER(orders, NOT ISBLANK(orders[delivered_at])), DATEDIFF(orders[order_date], orders[delivered_at], MINUTE) / 60)
Avg Refund Hours = AVERAGEX(FILTER(orders, NOT ISBLANK(orders[refund_completed_at]) && NOT ISBLANK(orders[refund_requested_at])), DATEDIFF(orders[refund_requested_at], orders[refund_completed_at], MINUTE) / 60)
Completed Refunds = COUNTROWS(FILTER(orders, NOT ISBLANK(orders[refund_completed_at])))
Refund SLA Breaches = COUNTROWS(FILTER(orders, NOT ISBLANK(orders[refund_completed_at]) && NOT ISBLANK(orders[refund_requested_at]) && DATEDIFF(orders[refund_requested_at], orders[refund_completed_at], MINUTE) > 4320))
```
Format Cancellation Rate as a percentage, hour measures to 2 decimals. Create four cards: Total Orders, Cancellation Rate, Avg Fulfillment Hours, Avg Refund Hours. Use a horizontal bar chart with cancellation_reason and Cancelled Orders (exclude blank reason). Use a line chart with order_date (month hierarchy) and Total Orders; another bar chart with category and Avg Fulfillment Hours. Add order-date and category slicers. Use a separate card for Refund SLA Breaches. Ensure KPI values agree with README baseline when slicers are cleared. Save as `Order_Management_Dashboard.pbix` and export a screenshot for GitHub. Do not claim a finished dashboard until you actually build and verify it.

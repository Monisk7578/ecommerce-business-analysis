USE ecommerce_ba_case_study;
-- 1. Baseline: one record per order; cancelled and returned are exclusive final statuses.
SELECT COUNT(*) AS total_orders,
 SUM(order_status = 'Cancelled') AS cancelled_orders,
 ROUND(100.0 * SUM(order_status = 'Cancelled') / NULLIF(COUNT(*),0),2) AS cancellation_pct,
 SUM(order_status = 'Returned') AS returned_orders,
 ROUND(AVG(TIMESTAMPDIFF(MINUTE,order_date,delivered_at))/60,2) AS avg_fulfillment_hours,
 ROUND(AVG(TIMESTAMPDIFF(MINUTE,refund_requested_at,refund_completed_at))/60,2) AS avg_refund_hours
FROM orders;
-- 2. Cancellation causes (counts, not proven causal effects)
SELECT cancellation_reason, COUNT(*) AS cancelled_orders
FROM orders WHERE order_status='Cancelled' GROUP BY cancellation_reason ORDER BY cancelled_orders DESC;
-- 3. Monthly order and cancellation trend (cohort = order month)
SELECT DATE_FORMAT(order_date,'%Y-%m') AS order_month, COUNT(*) AS total_orders,
 ROUND(100.0*SUM(order_status='Cancelled')/COUNT(*),2) AS cancellation_pct
FROM orders GROUP BY order_month ORDER BY order_month;
-- 4. Refund SLA breaches: only completed refunds are in this synthetic cohort.
SELECT COUNT(*) AS completed_refunds,
 SUM(TIMESTAMPDIFF(MINUTE,refund_requested_at,refund_completed_at)>72*60) AS refunds_over_72h
FROM orders WHERE refund_completed_at IS NOT NULL;
-- 5. Delivery SLA breaches; returned orders were also delivered.
SELECT category, COUNT(*) AS delivered_orders,
 ROUND(AVG(TIMESTAMPDIFF(MINUTE,order_date,delivered_at))/60,2) AS avg_hours,
 SUM(TIMESTAMPDIFF(MINUTE,order_date,delivered_at)>96*60) AS deliveries_over_96h
FROM orders WHERE delivered_at IS NOT NULL GROUP BY category ORDER BY avg_hours DESC;
-- 6. Data quality: expect zero invalid records.
SELECT COUNT(*) AS invalid_records FROM orders WHERE
 (shipped_at IS NOT NULL AND shipped_at < order_date) OR
 (delivered_at IS NOT NULL AND (shipped_at IS NULL OR delivered_at < shipped_at)) OR
 (refund_completed_at IS NOT NULL AND (refund_requested_at IS NULL OR refund_completed_at < refund_requested_at)) OR
 (order_status='Cancelled' AND delivered_at IS NOT NULL) OR
 (order_status IN ('Delivered','Returned') AND delivered_at IS NULL) OR
 (payment_status='Failed' AND refund_requested_at IS NOT NULL);

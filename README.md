# E-commerce Sales and Order Management Process Improvement
A simulated Business Analysis portfolio case study by Monish S. No real customers, employer data or stakeholder interviews were used.

## Deliverables
- `BRD.md`: scope, stakeholder matrix, gap analysis, requirements, user stories, acceptance criteria, UAT scenarios.
- `order_process_flows.drawio`: editable AS-IS and TO-BE process diagrams. Open using https://app.diagrams.net/ and select Device.
- `orders.csv`: 1,000 synthetic orders, July–September 2026 order cohort; downstream events may occur in October. One row per order.
- `01_create_and_load.sql`: run once in MySQL Workbench to create/load the separate `ecommerce_ba_case_study` database.
- `02_kpi_analysis.sql`: run after setup, compare results below.
- `POWER_BI.md`: dashboard build guide and DAX; PBIX must be built separately.

## Expected baseline results (synthetic)
| KPI | Value |
|---|---:|
| Total orders | 1,000 |
| Cancelled orders | 108 |
| Cancellation rate | 10.8% |
| Returned orders | 93 |
| Delivered (including returned) | 892 |
| Mean order-to-delivery time | 102.52 hours |
| Completed refunds | 190 |
| Mean refund turnaround | 118.64 hours |
| Refunds exceeding 72 hours | 139 |
| Deliveries exceeding 96 hours | 500 |

Cancellation reasons: Out of stock: 49, Dispatch delay: 28, Customer request: 20, Payment failed: 11. These are generated observations, not evidence of a real company's performance. Proposed controls and KPI targets are hypotheses, not validated improvements.

## Data dictionary
| Field | Meaning |
|---|---|
| order_id | Unique order identifier |
| order_date | Placement timestamp, cohort date |
| category | Product category |
| order_amount | Simulated order value in INR; gross placed amount, not net revenue |
| payment_status | Paid or Failed |
| order_status | Delivered, Returned or Cancelled; mutually exclusive final status |
| cancellation_reason | Reason for cancellation; blank otherwise |
| shipped_at, delivered_at | Shipment and delivery timestamps, blank for cancelled orders |
| return_reason | Return reason, blank for non-returned orders |
| refund_requested_at, refund_completed_at | Refund start and completion; blank where refund not applicable |

## Completion checklist
- [ ] Review BRD and explain every requirement in your own words.
- [ ] Open both diagrams and verify each branch; export PNGs.
- [ ] Execute MySQL scripts and capture actual results; data quality query should return zero.
- [ ] Build Power BI dashboard, verify totals and capture screenshot.
- [ ] Walk through UAT scenarios conceptually; no live system exists to execute them.
- [ ] Publish files and screenshots to GitHub; describe this as a simulated case study, not deployed business impact.

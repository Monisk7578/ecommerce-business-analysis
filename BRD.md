# Business Requirements Document | E-commerce Order Management
**Version:** 1.0 · **Status:** Portfolio draft / proposed solution · **Analyst:** Monish S

## 1. Executive summary
A fictional e-commerce retailer has order cancellation, delivery and refund delays. The objective is to redesign its order lifecycle, define requirements and monitor performance. This is a simulated case study, not work performed for an actual client. No interviews or implementation have been conducted.

## 2. Scope and assumptions
In scope: order creation, payment verification, stock reservation, shipping, delivery, pre-dispatch cancellation, returns, full refunds, customer status updates and operations reporting. Out of scope: partial refunds, exchanges, fraud detection, multi-item orders, tax settlement and real payment gateway integration. Assume one order per row, all orders prepaid except failed payments, and all sampled refund requests completed. Proposed return eligibility: within seven calendar days of delivery, subject to policy validation. Dataset covers orders placed July–September 2026; downstream events may extend beyond September.

## 3. Stakeholder analysis (hypothetical)
| Stakeholder | Need | Responsibility / engagement |
|---|---|---|
| Customer | Accurate order and refund updates | User persona; validate usability |
| Operations manager | Fewer delays and exceptions | Business owner; approves priorities |
| Warehouse team | Accurate reservations and dispatch queues | Validate inventory and shipping rules |
| Finance team | Timely, accurate refunds | Validate reconciliation and refund controls |
| Customer support | Visible status and exception reasons | Validate escalation and communication needs |
| Product / engineering | Testable requirements and integrations | Assess feasibility and delivery |

## 4. AS-IS gaps and proposed controls
| Gap hypothesis | Evidence to investigate | Proposed control |
|---|---|---|
| Stock checked after payment | Cancellation reasons | Reserve stock before payment; release on failure/timeout |
| Manual dispatch follow-up | Delivery and dispatch durations | Timestamped queue, SLA alerts |
| Manual refund follow-up | Refund turnaround and breaches | Track refund cases, automated eligible requests, escalation |
| Inconsistent customer updates | Not measured by this dataset | Event-driven notifications and audit trail |

## 5. Baseline and success metrics
Baseline calculated from 1,000 synthetic records; targets are illustrative and not achieved results.
| KPI | Definition | Baseline | Proposed target |
|---|---|---:|---:|
| Cancellation rate | Cancelled orders / all placed orders | 10.8% | <= 8% |
| Fulfillment time | Average hours from placement to delivery; includes returned orders | 102.52 h | <= 72 h |
| Refund turnaround | Average hours from refund request to completion; completed only | 118.64 h | <= 48 h |
| Refund SLA breaches | Completed refunds taking >72 hours | 139/190 | < 10% of completed refunds |

## 6. Functional requirements and user stories
| ID | Priority | Requirement / user story | Acceptance criteria |
|---|---|---|---|
| FR-01 | Must | As a customer, I want stock reserved before payment so unavailable items are not charged. | Given insufficient stock, when checkout is submitted, then payment is blocked and an out-of-stock message appears. On failed payment or reservation timeout, release stock. |
| FR-02 | Must | As operations, I want payment and order states synchronized. | Given payment success, when a unique confirmation is received, then mark paid and enqueue once. Failed or timed-out payment must not enqueue shipping. |
| FR-03 | Must | As warehouse staff, I want a timestamped dispatch queue. | Given a paid order, when it waits >24 hours without dispatch, then flag it to operations; capture shipment and delivery timestamps. |
| FR-04 | Must | As a customer, I want to cancel before dispatch and obtain a refund if paid. | Given a paid, unshipped order, when cancellation is approved, then release stock, create one refund case and notify customer. Failed payments create no refund. |
| FR-05 | Must | As a customer, I want eligible returns processed and tracked. | Given a delivered order within the proposed seven-day window, when a return is requested, then create a case; after inspection approves it, initiate one full refund. Ineligible/rejected returns record a reason. |
| FR-06 | Must | As finance, I want refund aging and escalation. | Given an open refund request, when 72 hours elapse, then flag for escalation; completion records the payment reference and timestamp. Duplicate requests must not create duplicate payments. |
| FR-07 | Should | As support, I want visible status history. | When a relevant status changes, display the timestamp and reason; trigger customer notification and log delivery outcome. |
| FR-08 | Should | As operations manager, I want an order KPI dashboard. | Given the selected order-date cohort, show the defined KPIs, counts, trends and cause breakdowns; totals reconcile to source orders. |

## 7. Non-functional requirements
- Role-based access for operational and finance actions; restrict customer details to authorized staff.
- Audit log for payment, cancellation and refund status changes; maintain timestamps and actor identifiers.
- Idempotent payment and refund handling; avoid duplicate financial transactions.
- Proposed availability and performance targets must be agreed with engineering; no measured performance claims.

## 8. UAT plan (not executed)
| Test | Requirement | Input / action | Expected result |
|---|---|---|---|
| UAT-01 | FR-01 | Checkout item with zero stock | Payment blocked; reason displayed |
| UAT-02 | FR-01/02 | Fail payment after reservation | Stock released; no dispatch |
| UAT-03 | FR-02 | Repeat successful callback | One dispatch queue item |
| UAT-04 | FR-03 | Paid order unshipped >24 h | Alert shown |
| UAT-05 | FR-04 | Cancel paid order before dispatch | One refund case; stock released |
| UAT-06 | FR-05 | Eligible return passes inspection | Refund created once |
| UAT-07 | FR-05 | Return outside policy | Reason recorded; no refund |
| UAT-08 | FR-06 | Refund open >72 h | Escalation flag |
| UAT-09 | FR-07 | Order status changes | Timestamp, notification log visible |
| UAT-10 | FR-08 | Load synthetic dataset | Counts and KPI values match SQL baseline |

## 9. Risks, dependencies and sign-off
Payment gateway integration, inventory accuracy, courier status updates and return policy validation are dependencies. Risks include inaccurate stock, duplicate callbacks and operational adoption. Proposed approval: operations owner, finance owner and product owner validate scope, requirements and targets. Approval is not obtained in this simulated project.

# 05 · Business Rules & Integration

## Risk and activation decision rules

| ID | Condition | Required outcome |
|---|---|---|
| BK-BR01 | Missing mandatory data | Reject submission with validation feedback |
| BK-BR02 | Identity inconclusive or duplicate unresolved | Hold; assign exception case |
| BK-BR03 | High risk or potential screening match | Refer for authorised review; ECDD as applicable |
| BK-BR04 | All required checks and approvals complete | Permit controlled account creation |
| BK-BR05 | API timeout or unknown creation result | Reconcile before retry; prevent duplicate account |
| BK-BR06 | Any compliance decision | Record actor, time, reason and policy version |

## Logical architecture

```mermaid
flowchart LR
  A[Digital channel] --> B[Onboarding orchestration]
  B --> C[Identity verification]
  B --> D[Screening & risk rules]
  B --> E[Compliance case mgmt]
  E --> F[Core banking API]
  B --> G[Audit & reporting store]
```

## Interface controls

| Interface | Information / controls |
|---|---|
| Identity & screening | Verification reference, status, evidence pointer; minimise personal data |
| Core banking | Application ID, approved customer reference, request token; idempotency & reconciliation |
| Case management | Risk rating, rule version, reason codes, review status; role-controlled authority |

## Conceptual data model

Customer 1:N Application; Application 1:N Verification; Application 1:N Risk Assessment; Risk Assessment 1:N Compliance Case; Application 1:N Audit Event.

Store references and evidence access controls rather than duplicating identity documents unnecessarily.

## Design option

Prefer an orchestration layer integrating existing approved providers over a complete core replacement. Compare cost, vendor dependency, control evidence and operational resilience before approval.

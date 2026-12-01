# 07 · Governance

## RAID log (extract)

| Type | Item | Impact | Mitigation / owner |
|---|---|---|---|
| Risk | Personal data exposure | Critical | Minimise data, access controls / Security |
| Risk | Incorrect risk classification | High | Rule tests and manual review / Risk |
| Risk | Provider or core API failure | High | Safe hold, reconciliation / Architect |
| Risk | Control non-compliance | Critical | Policy review and sign-off / Compliance |
| Dependency | Approved screening provider available | High | Architecture interface reviews |
| Assumption | Policy versions can be referenced in audit events | Medium | Confirm with Compliance in discovery |

## Decision log

| ID | Decision | Rationale | Status |
|---|---|---|---|
| D-01 | Orchestration over core replacement | Lower delivery risk; reuse approved providers | Proposed |
| D-02 | No auto-activation with unresolved checks | Control integrity | Proposed |
| D-03 | Idempotent core banking create with reconcile-before-retry | Prevent duplicate accounts | Proposed |

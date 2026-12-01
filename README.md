# Digital Banking & KYC Transformation

![KYC Hero](assets/images/hero.jpg)

> **Independent simulated case study** · Mid-level / Technical Business Analyst · Australian retail banking context  
> Proposed delivery: **20 weeks** · Focus: retail onboarding, identity, risk-based compliance

Redesign retail customer onboarding with electronic identity verification, duplicate detection, sanctions/PEP screening, risk-based due diligence, and controlled core-banking activation — with a complete audit trail.

---

## Snapshot KPIs (proposed targets)

| Metric | Assumed baseline | Proposed target |
|---|---|---|
| Mean onboarding time | 5 days | **1 day (−80%)** |
| Application abandonment | 25% | **10%** |
| Processing cost / application | Baseline to establish | **40% relative reduction** |
| Customer satisfaction | Baseline to establish | **90% positive** |
| Mandatory audit event coverage | Baseline to establish | **100%** |

![Onboarding UI concept](assets/images/onboarding-ui.jpg)

<p align="center"><em>Concept onboarding experience — synthetic UI for portfolio presentation only.</em></p>

---

## Why this case study

Banking BA work sits at the intersection of **customer experience, risk, privacy and integration**. This pack shows how to:

- Frame a transformation business case with measurable funnel outcomes  
- Engage compliance, risk, privacy and architecture stakeholders  
- Encode activation rules so unsafe automation cannot create accounts  
- Trace stories → rules → tests → release gates  

---

## Journey at a glance

![TO-BE journey](assets/diagrams/to-be-journey.svg)

```mermaid
flowchart LR
  A[Digital channel] --> B[Onboarding orchestration]
  B --> C[Identity + screening + risk rules]
  C --> D[Compliance case management]
  D --> E[Core banking API]
  E --> F[Audit & reporting]
```

**Design principle:** prefer an orchestration layer integrating approved providers over core-banking replacement.

---

## Repository map

| Folder | What you'll find |
|---|---|
| [01-business-case](01-business-case/) | Charter, scope, benefits & root-cause hypotheses |
| [02-discovery](02-discovery/) | Stakeholders, RACI, elicitation approach |
| [03-requirements](03-requirements/) | FR/NFR pack, MoSCoW backlog, compliance notes |
| [04-process-modelling](04-process-modelling/) | AS-IS / TO-BE, exception paths |
| [05-solution-design](05-solution-design/) | Business rules, architecture, data model, APIs |
| [06-testing](06-testing/) | Stories, UAT, release gates |
| [07-governance](07-governance/) | RAID, decision log, change control |
| [08-analytics](08-analytics/) | Synthetic funnel data, SQL, metric definitions |
| [09-delivery](09-delivery/) | 20-week roadmap, training, benefits plan |

---

## Control highlight

No unresolved mandatory check permits automatic activation. Failed/inconclusive identity, potential matches, or unresolved duplicates enter review queues. High-risk cases require enhanced due diligence under approved policy (`BK-BR01`–`BK-BR06`).

---

## Compliance note (design only)

AML/CTF, CDD / ECDD, privacy and applicable APRA considerations are **design inputs**, not a legal compliance assessment. Confirm current obligations with qualified control owners before any real release. Useful references: [AUSTRAC](https://www.austrac.gov.au), [OAIC](https://www.oaic.gov.au), [APRA](https://www.apra.gov.au).

---

## Simulation disclosure

All organisations, baselines, targets, timelines and solution designs are **illustrative**. No real customer data, employer information, implementation results, or stakeholder approvals are claimed.

---

## Author

**Ashutosh Ramesh Bhosale** · ICT Business Analyst  
[LinkedIn](https://www.linkedin.com/in/ashutosh-bhosalee/) · [GitHub](https://github.com/Ashb8)

Sibling case study: [enterprise-itsm-transformation](https://github.com/Ashb8/enterprise-itsm-transformation)

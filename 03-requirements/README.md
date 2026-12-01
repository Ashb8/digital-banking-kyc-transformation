# 03 · Requirements & Control Design

## Functional requirements

| ID | Requirement | Priority |
|---|---|---|
| BK-FR01 | Capture and validate customer application data | Must |
| BK-FR02 | Integrate identity verification and manage exceptions | Must |
| BK-FR03 | Detect possible duplicate customers and refer for review | Must |
| BK-FR04 | Apply versioned, approved risk classification rules | Must |
| BK-FR05 | Integrate sanctions and PEP screening; review potential matches | Must |
| BK-FR06 | Create enhanced due diligence and remediation cases | Must |
| BK-FR07 | Activate accounts via controlled core banking API | Must |
| BK-FR08 | Record decision evidence and audit events | Must |
| BK-FR09 | Schedule ongoing reviews based on approved risk policy | Must |
| BK-FR10 | Provide notifications and operational reporting | Should |

## Non-functional requirements

| ID | Proposed acceptance target |
|---|---|
| BK-NFR01 | Encryption at rest and in transit; least privilege and MFA |
| BK-NFR02 | 99.95% monthly service availability; agreed exclusions |
| BK-NFR03 | 95% of standard API requests within 2 seconds under agreed load |
| BK-NFR04 | Tamper-evident audit events and privacy-controlled access |
| BK-NFR05 | 10,000 applications/day design capacity; WCAG 2.2 AA target |
| BK-NFR06 | Recovery time: 2 hours; recovery point: 15 minutes |

## Compliance validation note

AML/CTF, initial and ongoing CDD, enhanced due diligence, privacy and applicable APRA obligations must be confirmed by qualified control owners before release. These are **design considerations**, not a legal compliance assessment.

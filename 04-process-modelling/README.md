# 04 · Process Modelling

## AS-IS

```mermaid
flowchart TD
  A[Customer submits application] --> B[Documents manually collected]
  B --> C[Manual identity checks]
  C --> D[Manual risk assessment]
  D --> E[Compliance review & re-entry]
  E --> F[Account activated after approval]
```

## TO-BE

```mermaid
flowchart TD
  A[Digital application & validation] --> B[Identity & duplicate checks]
  B --> C[Screening & risk assessment]
  C --> D{Exception / high risk?}
  D -->|Yes| E[Risk-based review / ECDD]
  D -->|No| F[Authorised activation via API]
  E -->|Approved| F
  F --> G[Notification & audit reporting]
```

## Exception paths

- Failed or inconclusive identity checks → review queue  
- Potential matches or unresolved duplicates → investigation (no automatic merge)  
- High-risk cases → enhanced due diligence under approved policy  
- **No unresolved mandatory checks permit automatic activation**

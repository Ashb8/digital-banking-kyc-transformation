# 06 · Validation & Traceability

## Stories / tests / requirements

| Story / test / req. | Scenario and expected acceptance result |
|---|---|
| US01 / TC01 / FR01 | Valid application creates reference; invalid fields prevent submission |
| US02 / TC02 / FR02 | Identity inconclusive/offline → hold, record exception, allow authorised review |
| US03 / TC03 / FR03 | Potential duplicate → flag for investigation; no automatic merge |
| US04 / TC04 / FR04–06 | High-risk → create due diligence case, restrict activation, record rule version |
| US05 / TC05 / FR07 | Repeated creation token / uncertain API outcome → reconcile; no second account |
| US06 / TC06 / FR08 | Reviewer decision captures actor, timestamp, rationale, evidence reference |

## Release gate (proposed)

- Compliance and security approval  
- Reconciled migration  
- Passed critical UAT  
- Tested fallback and rollback  
- Training complete  

> No real sign-off has been obtained in this simulation.

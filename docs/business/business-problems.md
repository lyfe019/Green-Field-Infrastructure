# Business risks and engineering priorities

I prioritized the failure modes that could affect a customer order even when the application itself was functioning correctly.

| Risk in the scenario | Potential impact | Design response |
|---|---|---|
| BP-01 · Capacity tied to existing hosts | Expansion requires repeated network changes | A /16 address space leaves room for additional subnets. Compute sizing still requires load data. |
| BP-02 · Shared network permissions | A compromised web host could reach unrelated services | Independent subnet policies with explicit inbound defaults |
| BP-03 · Direct database access | A web-tier compromise could expose customer and transaction records | Application subnet is the only source allowed to initiate database traffic on 5432 |
| BP-04 · Files on individual servers | A VM rebuild could interrupt delivery tracking | Independent Blob containers with versioning and deletion retention |
| BP-05 · Manual configuration | Different operators could create different environments | Versioned HCL, provider locks, policy tests and plan review |

The project addresses infrastructure controls. Measuring order throughput, recovery time or financial savings would require a running application and baseline measurements.

[Traceability](requirements.md)

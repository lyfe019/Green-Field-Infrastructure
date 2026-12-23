# Requirements and verification coverage

I used the business risks to define testable infrastructure properties. The test IDs link this design to the [verification plan](../testing/test-plan.md). [Recorded results](../testing/verification-results.md) identify which checks have run.

| ID | Business objective | Implementation | Check |
|---|---|---|---|
| BR-001 | Leave room for expansion | /16 VNet, four allocated /24 ranges | T03 |
| BR-002 | Separate workload responsibilities | Four subnets with distinct NSGs | T03–T04 |
| BR-003 | Restrict database traffic | Only the app subnet can initiate TCP 5432 | T04, T11 |
| BR-004 | Identify the administrator and source | SSH key plus trusted IPv4 /32 | T05 |
| BR-005 | Decouple records from the VM | Three independently named Blob containers | T07 |
| BR-006 | Keep business traffic private | Private Link, managed identity and public network disabled by default | T06–T08 |
| BR-007 | Preserve the standard service hostname | Private DNS zone, zone group and VNet link | T06 |
| BR-008 | Make environments reproducible | Locked Terraform roots and tracked resource group | T01–T02 |
| BR-009 | Protect change history | Reviewed plans, state comparison and independent backend | T09–T10 |
| BR-010 | Bound the lifecycle of billable resources | Separate workload teardown and backend retention | T12 |

My highest-priority live checks are the denied web-to-database path and the authorized private Blob read. Both need a working positive control to distinguish policy enforcement from a broken service.

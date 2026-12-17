# Requirements and traceability
| ID | Requirement | Solution | Test |
|---|---|---|---|
| BR-001 | Expansion capacity | /16 VNet | T03 |
| BR-002 | Workload separation | Four /24 subnets | T03 |
| BR-003 | Restrict database traffic | NSG policy | T04, T11 |
| BR-004 | Controlled administration | SSH /32 and key | T05 |
| BR-005 | Independent file storage | Blob containers | T07 |
| BR-006 | Private storage access | Private endpoint and disabled public network | T06–T08 |
| BR-007 | Private DNS | Linked DNS zone | T06 |
| BR-008 | Repeatable provisioning | Terraform | T01–T02 |
| BR-009 | Managed changes | State and reviewed plans | T09–T10 |

Acceptance requires actual recorded results; empty workload subnets cannot demonstrate live application traffic.

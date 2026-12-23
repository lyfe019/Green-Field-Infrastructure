# Verification results · 23 December 2026

## Repository checks

| Check | Outcome | Evidence |
|---|---|---|
| Terraform 1.9.8 formatting | Passed for the repository | [Local run](../../evidence/local/2026-12-23-offline.txt) |
| Shell syntax | Both project scripts passed bash -n | [Local run](../../evidence/local/2026-12-23-offline.txt) |
| Isolated input and local map tests | 6 passed, 0 failed | [Test cases](../../tests/offline/network.tftest.hcl) · [Output](../../evidence/local/2026-12-23-offline.txt) |
| HCL parsing and configuration review | 12 Terraform files parsed. Checked the resource inventory, subnet ranges, security rules, identity and storage settings | [Review](../../evidence/local/2026-12-23-configuration.txt) |
| AzureRM 4.81.0 installation | Both roots initialized with their generated lock files | [Provider log](../../evidence/local/2026-12-23-provider.txt) |

The success message for the offline module applies only to variables and local expressions. The two provider-backed roots need their own validation.

## Deployment tests

| ID | Status | Evidence or reason |
|---|---|---|
| T01 | Blocked after initialization | The local runtime denied the provider's Unix socket in both roots. Terraform could not load its schema. [Details](../../evidence/local/2026-12-23-provider.txt) · [CI workflow](../../.github/workflows/terraform-validation.yml) |
| T02 | Historical apply only | [Original exercise](../../evidence/deployment/README.md) recorded one addition. No current state or CLI comparison was available |
| T03–T04 | No live observations | HCL checks cover address ranges and rule definitions. No live subnet or NSG inventory was supplied |
| T05–T08 | No live observations | Requires the VM, authorized clients and a deployed endpoint. See [connectivity checks](../../evidence/connectivity-tests/README.md) |
| T09 | No convergence plan | Requires current state and Azure access |
| T10 | No migration performed | Requires an existing verified state and a dedicated backend |
| T11 | Outside the baseline deployment | The three workload subnets contain no servers |
| T12 | No teardown performed | No Azure resources were created, changed or deleted in this revision |

Use the [test plan](test-plan.md) to collect dated observations. Keep historical and current outcomes separate.

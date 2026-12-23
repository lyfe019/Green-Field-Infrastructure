# Engineering evidence

**23 December 2026** · Terraform 1.9.8 · AzureRM 4.81.0

I separated the evidence by the question each artifact can answer. The most useful starting point is the [offline execution log](local/2026-12-23-offline.txt), which records six passing tests.

| Question | Source | Scope |
|---|---|---|
| Does the policy map match the design? | [Test definitions](../tests/offline/network.tftest.hcl) and [execution](local/2026-12-23-offline.txt) | Inputs, local expressions and expected failures |
| Which resources are defined? | [HCL review](local/2026-12-23-configuration.txt) | Static expansion of both roots |
| Did Terraform load the provider schema? | [Provider diagnostics](local/2026-12-23-provider.txt) | Installation succeeded. Socket creation failed during validation. |
| What was deployed? | [Deployment history](deployment/README.md) | Historical resource group creation only |
| What would verify the live controls? | [Connectivity criteria](connectivity-tests/README.md) and [portal evidence](screenshots/README.md) | No live results supplied |

Published records exclude credentials, plan files and Terraform state. [Verification report](../docs/testing/verification-results.md)

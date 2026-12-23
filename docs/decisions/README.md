# Architecture decisions

I recorded the trade-offs behind the GreenField design and the conditions that would cause me to change it. Each record describes the chosen configuration. Deployment evidence is tracked [separately](../testing/verification-results.md).

| Decision | Engineering question |
|---|---|
| [01 · Network segmentation](ADR-001-network-segmentation.md) | How much isolation does the first release need? |
| [02 · Subnet security groups](ADR-002-subnet-level-nsgs.md) | Where should the default inbound decision live? |
| [03 · Private business storage](ADR-003-private-storage.md) | How can a replacement VM reach business records securely? |
| [04 · Terraform state ownership](ADR-004-terraform-state.md) | What happens to state when the workload is removed? |
| [05 · Operator authentication](ADR-005-azure-cli-authentication.md) | How should interactive changes and automated checks authenticate? |
| [06 · Management VM](ADR-006-management-vm.md) | How can an operator test private DNS and Blob access from inside the network? |
| [07 · Azure system routing](ADR-007-system-routing.md) | Does traffic between these four subnets need custom routes? |

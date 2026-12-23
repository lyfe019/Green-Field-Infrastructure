# Deployment history

The original project record reports one successful Terraform addition, the resource group `rg-greenfield-prod` in East US 2, using AzureRM 4.81.0. It contains no independent state extract or Azure inventory. I treat that record as historical context.

The [current configuration](../../docs/architecture/resource-inventory.md) expands to 37 managed workload instances. The original group retains its Terraform address, `azurerm_resource_group.greenfield`. That continuity matters because applying the full configuration from an unrelated state could conflict with an existing group.

[Deployment controls](../../docs/deployment/deployment-guide.md) · [Provider diagnostics](../local/2026-12-23-provider.txt)

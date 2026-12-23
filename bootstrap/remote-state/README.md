# Independent state backend

I separated the backend from the workload so retiring a management VM or removing a resource group cannot also delete the state store through the workload plan.

[This root](main.tf) defines a dedicated group, a versioned account, a private container and a Blob Data Contributor assignment for the operator. It reads the current client identity. Shared keys and anonymous Blob access are disabled. The account remains network-accessible from the operator workstation and requires a separate network review.

## Operational boundary

This root owns its own local state. Its use is optional and requires an available storage name distinct from the business account. Existing remote state requires reconciliation before a new bootstrap. The following operator commands assume [an authenticated subscription](../../docs/deployment/azure-authentication.md).

```bash
cd bootstrap/remote-state
terraform init
terraform fmt -check
terraform validate
read -r -p "New backend account name: " STATE_ACCOUNT
az storage account check-name --name "$STATE_ACCOUNT" --query nameAvailable -o tsv
```

The plan is eligible for review only when the account name is available and the destination group is dedicated to state.

```bash
terraform plan -out=bootstrap.tfplan -var="state_account_name=$STATE_ACCOUNT"
terraform show bootstrap.tfplan
```

The approved plan is applied with `terraform apply bootstrap.tfplan`. The output `terraform output -raw state_account_name` identifies the migration target. Access depends on role propagation. The bootstrap state requires a separate protected backup. [Migration and recovery](../../docs/operations/state-management.md)

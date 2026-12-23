# Independent state store

Use this module once if you want Terraform to own the separate backend. Skip it if you already have a backend or used the handbook's Azure CLI procedure. The module creates a dedicated group, a storage account, a private tfstate container and an operator role assignment. Its own state remains local.

From the repository root, complete [authentication](../../docs/deployment/azure-authentication.md) and choose a globally unique account name different from the business account.

```bash
cd bootstrap/remote-state
terraform init
terraform fmt -check
terraform validate
read -r -p "New backend account name: " STATE_ACCOUNT
az storage account check-name --name "$STATE_ACCOUNT" --query nameAvailable -o tsv
```

Confirm that the name is available and the group is dedicated to this backend. Review the saved plan.

```bash
terraform plan -out=bootstrap.tfplan -var="state_account_name=$STATE_ACCOUNT"
terraform show bootstrap.tfplan
```

After approval, run `terraform apply bootstrap.tfplan`. Check `terraform output -raw state_account_name`. Wait for the operator role to propagate. Preserve this module's state securely outside Git. See [migration and recovery](../../docs/operations/state-management.md).

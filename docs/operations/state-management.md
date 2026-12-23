# State continuity and recovery

I chose a separate storage account for the backend because the business account belongs to the workload it would otherwise track. The migration criteria are identical resource addresses, an accessible remote state blob and a zero-change plan.

## Migration controls

The operator must hold exclusive write access during migration. A verified local state, the [independent backend](../../bootstrap/remote-state/README.md) and appropriate Blob permissions are prerequisites. Existing remote state remains with its current backend until ownership is reconciled.

The baseline below runs from `infrastructure/` and keeps state outside the repository. Access restrictions on Windows also depend on folder permissions.

```bash
umask 077
BACKUP=$(mktemp -d "$HOME/greenfield-state.XXXXXX")
terraform state pull > "$BACKUP/before.tfstate"
terraform state list | sort > "$BACKUP/before.txt"
```

Confirm a successful pull, nonempty backup and expected address list before continuing. Set the destination in the same shell.

```bash
read -r -p "Backend storage account name: " STATE_ACCOUNT
az storage blob exists --account-name "$STATE_ACCOUNT" --container-name tfstate \
  --name greenfield-prod.tfstate --auth-mode login --query exists -o tsv
```

## Destination check

A new destination should return false. Stop on an error or an existing blob and reconcile the destination. Uncomment only the Terraform block in [backend.tf](../../infrastructure/backend.tf). Review the destination before confirming the copy.

```bash
terraform init -migrate-state \
  -backend-config="storage_account_name=$STATE_ACCOUNT" \
  -backend-config="container_name=tfstate" \
  -backend-config="key=greenfield-prod.tfstate"
terraform state list | sort > "$BACKUP/after.txt"
diff -u "$BACKUP/before.txt" "$BACKUP/after.txt"
terraform plan -detailed-exitcode
```

## Acceptance and recovery

The expected result is an empty difference and exit code 0. Confirm the remote blob exists. Retain the secure backup. If anything differs, stop writes and investigate the selected workspace, subscription and state lineage. Avoid forced state pushes or overwriting a destination that has received newer changes.

The backend uses Entra ID and blob lease locking. Its network settings are independent of the business account. Limit access to trusted clients where practical. Retain the backend until all dependent workloads and retention obligations are resolved.

# Migrating workload state

Start with a verified local workload state. For an existing remote backend use its current settings. The migration below is for moving local state once.

1. Create the [separate state store](../../bootstrap/remote-state/README.md) or use the CLI method in the handbook. Check that the dedicated account and private container exist and the selected operator has Blob access.
2. Close other writers. From `infrastructure/`, capture the baseline in a private directory outside the repository. Restrict Windows folder permissions as appropriate.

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

3. A new destination should return false. Stop on an error or an existing blob and reconcile the destination. Uncomment only the Terraform block in [backend.tf](../../infrastructure/backend.tf). Review the destination before confirming the copy.

```bash
terraform init -migrate-state \
  -backend-config="storage_account_name=$STATE_ACCOUNT" \
  -backend-config="container_name=tfstate" \
  -backend-config="key=greenfield-prod.tfstate"
terraform state list | sort > "$BACKUP/after.txt"
diff -u "$BACKUP/before.txt" "$BACKUP/after.txt"
terraform plan -detailed-exitcode
```

4. Expect identical addresses and exit code 0. Confirm the remote blob exists. Retain the secure backup. If anything differs, stop writes and investigate the selected workspace, subscription and state lineage. Avoid forced state pushes or overwriting a destination that has received newer changes.

The backend uses Entra ID and blob lease locking. Its network settings are independent of the business account. Limit access to trusted clients where practical. Retain the backend until all dependent workloads and retention obligations are resolved.

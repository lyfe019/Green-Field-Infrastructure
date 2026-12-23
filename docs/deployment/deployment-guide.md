# Release controls for the workload

I separated validation from changes to Azure. The [GitHub workflow](../../.github/workflows/terraform-validation.yml) performs checks only. An operator reviews a saved plan against the correct subscription and state before an apply.

## State ownership

The historical record identifies one resource group. The first release risk is conflicting ownership if the original state is still active. The following read-only check assumes the [required tools](prerequisites.md) and [operator identity](azure-authentication.md).

```bash
az group exists --name rg-greenfield-prod
```

- **New environment.** If the group does not exist and there is no state to recover, proceed with the default local backend.
- **Existing environment.** The historical record identifies this group. If it exists, locate the state that manages it. Back it up securely outside Git and stop changes from the old directory. For local state, bring the matching state and reviewed lock file into the workload directory. For remote state, configure that same backend and workspace before initialization. Confirm the selected subscription, state addresses and actual resource IDs. Resolve any missing ownership records before applying.

If a previously tracked resource has disappeared unexpectedly, investigate before recreating it. Avoid a second state managing the same group.

## Environment inputs

The local preparation block runs from the repository root and preserves any existing input file.

```bash
bash scripts/test-offline.sh
cd infrastructure
test -f terraform.tfvars || cp terraform.tfvars.example terraform.tfvars
```

Edit the [inputs](../../infrastructure/README.md). Use your own trusted IPv4 /32 and a unique business storage name. The example IP is reserved for documentation. Verify the SSH public key and the chosen account name for a new deployment.

```bash
test -s "$HOME/.ssh/greenfield_lab.pub" && echo "Public key present"
read -r -p "New storage account name from terraform.tfvars: " ACCOUNT
az storage account check-name --name "$ACCOUNT" --query nameAvailable -o tsv
```

A new name must be available. An account already managed by this state should instead be verified by resource ID. Adjust the key check for a custom path.

## Plan review

```bash
terraform init
terraform fmt -check -recursive
terraform validate
terraform workspace show
```

For an existing deployment, run `terraform state list` and `terraform state show azurerm_resource_group.greenfield` before planning. Check the group ID in private.

```bash
terraform plan -out=greenfield.tfplan
terraform show greenfield.tfplan
```

The configuration defines 37 managed instances. A clean initial plan would normally add 37. A matching state that already tracks only the unchanged group would normally add 36. Treat the actual plan as authoritative. Stop on unexplained deletes, replacements, public exposure or scope changes.

## Approved execution

Deployment incurs charges. The operator executes only the approved saved plan and compares the resulting inventory with the architecture.

```bash
terraform apply greenfield.tfplan
terraform output
bash ../scripts/verify-infrastructure.sh
```

Follow the [verification plan](../testing/test-plan.md). Save redacted results only. Review [state migration](../operations/state-management.md) and the [teardown procedure](teardown-guide.md) before retiring the environment.

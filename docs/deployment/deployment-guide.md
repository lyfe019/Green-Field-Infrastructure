# Deploying GreenField

The repository already contains the complete workload. The [handbook](../../handbook/GreenField-Terraform-Handbook.pdf) builds the same design incrementally. Use one workflow.

## 1. Establish who owns the existing resources

Complete the [prerequisites](prerequisites.md) and [Azure sign-in](azure-authentication.md). Check the selected subscription and run the following read-only command.

```bash
az group exists --name rg-greenfield-prod
```

- **New environment.** If the group does not exist and there is no state to recover, proceed with the default local backend.
- **Existing environment.** The original exercise reported creating this group. If it exists, locate the state that manages it. Back it up securely outside Git and stop changes from the old directory. For local state, bring the matching state and reviewed lock file into the workload directory. For remote state, configure that same backend and workspace before initialization. Confirm the selected subscription, state addresses and actual resource IDs. Resolve any missing ownership records before applying.

If a previously tracked resource has disappeared unexpectedly, investigate before recreating it. Avoid a second state managing the same group.

## 2. Prepare local inputs

From the repository root, run the offline checks, enter the module and create an input file only if one does not already exist.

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

## 3. Validate and review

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

## 4. Apply only the reviewed plan

Deployment incurs charges. Run this block only after approving the displayed actions.

```bash
terraform apply greenfield.tfplan
terraform output
bash ../scripts/verify-infrastructure.sh
```

Follow the [verification plan](../testing/test-plan.md). Save redacted results only. Review [state migration](../operations/state-management.md) and the [teardown procedure](teardown-guide.md) before closing the lab.

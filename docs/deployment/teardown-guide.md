# Workload retirement

I kept the optional remote state backend outside the workload root so it can survive a workload teardown. The business storage account belongs to the workload and is in scope for destruction. Retention settings are insufficient protection against deleting an entire account.

## Approval boundary

Retirement requires confirmed subscription and state ownership, independent copies of required business files and state, and an inventory showing that no unrelated resources share the group. From `infrastructure/`, the review artifact is a saved destroy plan.

```bash
terraform plan -destroy -out=destroy.tfplan
terraform show destroy.tfplan
```

The destructive action is a separate approval decision. Only the reviewed plan is eligible for execution.

```bash
terraform apply destroy.tfplan
terraform state list
az group exists --name rg-greenfield-prod
```

**T12 acceptance** requires an empty managed workload state and an absent resource group. The optional backend has a separate owner and retention period. No teardown is recorded for this project.

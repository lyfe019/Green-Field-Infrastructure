# Deployment guide
1. Complete [prerequisites](prerequisites.md) and [authentication](azure-authentication.md).
2. From repository root, enter `infrastructure/`. Copy `terraform.tfvars.example` to `terraform.tfvars`. Replace the documentation IP with your actual trusted public IPv4 /32 and choose a globally unique storage name. Confirm SSH key exists.
3. For a fresh deployment run:
```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=greenfield.tfplan
terraform show greenfield.tfplan
terraform apply greenfield.tfplan
terraform output
```
4. Verify using `bash ../scripts/verify-infrastructure.sh` and the [test plan](../testing/test-plan.md).
5. Record sanitized evidence and migrate state only after verification.

## Existing GreenField deployment
Do not apply this scaffold as a new independent state against the same resource names. Back up existing state securely, copy it and the original lock file into `infrastructure/` only if using local state, and verify `terraform state list` and plan before apply. If remote state is already in use, configure the same backend instead. Keep the old directory inactive. The Resource Group address is preserved. Never apply a plan that unexpectedly replaces or deletes existing resources.

The scaffold contains the full configuration; a fresh plan proposes all resources, not the one-resource incremental plan in the handbook. Public storage is disabled by default (a deliberate hardening change).

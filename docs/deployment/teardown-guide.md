# Teardown
Back up required blobs and state; confirm subscription and ensure no unrelated resources share the group. From infrastructure:
```bash
terraform plan -destroy -out=destroy.tfplan
terraform show destroy.tfplan
terraform apply destroy.tfplan
terraform state list
az group exists --name rg-greenfield-prod
```
Expected: empty state and false. Keep the backend until workload teardown and audit retention are complete. Only then consider destroying the separate bootstrap configuration. Deletion is irreversible for data without backups.

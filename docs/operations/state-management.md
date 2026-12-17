# State management
Local state is the starting point. Bootstrap a separate state store using `bootstrap/remote-state/` and its README. Keep bootstrap state securely outside Git. Before migration, back up workload state securely outside the repository.

Uncomment the backend block in `infrastructure/backend.tf`, then from infrastructure:
```bash
terraform init -migrate-state -backend-config="storage_account_name=YOUR_STATE_ACCOUNT" -backend-config="container_name=tfstate" -backend-config="key=greenfield-prod.tfstate"
terraform state list
terraform plan
```
Confirm the destination before approving migration. The backend uses Entra ID and blob lease locking. Verify state addresses and convergence. Restrict backend network access to trusted clients where feasible. Never delete the backend before workload teardown.

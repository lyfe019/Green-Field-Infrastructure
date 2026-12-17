# Verification plan
| ID | Procedure | Expected |
|---|---|---|
| T01 | terraform validate | Valid |
| T02 | az group show / state list | Group tracked |
| T03 | az network vnet subnet list | Four correct CIDRs |
| T04 | Inspect NSG rules and associations | Intended rules and deny precedence |
| T05 | SSH from trusted and independent untrusted IP | Allow / deny |
| T06 | VM: getent ahostsv4 STORAGE.blob.core.windows.net | Endpoint private IP |
| T07 | VM: identity login, blob upload/download | Matching content |
| T08 | Authorized external client attempts blob access | Network denial |
| T09 | terraform plan -detailed-exitcode | 0 after convergence |
| T10 | Verify backend migration and state list | Same resource addresses |
| T11 | Temporary tier workloads with listening services | Allowed and denied traffic matches design |
| T12 | Reviewed destroy | Resources removed |

On VM (install Azure CLI from official Microsoft instructions if missing):
```bash
az login --identity
ACCOUNT=REPLACE_WITH_STORAGE_NAME
printf 'GreenField test
' > lab.txt
az storage blob upload --account-name "$ACCOUNT" --container-name business-documents --name lab.txt --file lab.txt --auth-mode login --overwrite true
az storage blob download --account-name "$ACCOUNT" --container-name business-documents --name lab.txt --file downloaded.txt --auth-mode login
cmp lab.txt downloaded.txt
```
A 403 alone does not establish network denial; use an independently authorized external identity for T08. T11 requires temporary workloads and is deferred until available.

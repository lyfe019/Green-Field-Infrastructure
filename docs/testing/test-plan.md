# Verification design

I coupled each claim with an observable result. The [offline tests](../../tests/offline/network.tftest.hcl) check intended policy. The live checks below establish whether Azure enforces that policy after provisioning. The [results register](verification-results.md) separates those two levels of evidence.

## Acceptance matrix

| ID | Procedure | Acceptance criterion |
|---|---|---|
| T01 | Run terraform fmt -check, init -backend=false and validate in both fresh roots | Exit code 0 for both configurations using the locked provider |
| T02 | Compare az group show and terraform state show for the Resource Group | Both identify the same group in East US 2 |
| T03 | List subnets and compare to the [address plan](../architecture/network-design.md) | Four expected CIDRs and matching NSG associations |
| T04 | Compare all four NSGs with the [security drawing](../../diagrams/network-security.svg) | Eight TCP allows and four priority-4000 denies with correct sources and ports |
| T05 | Test SSH from the trusted network and a separate authorized test network outside the /32 | Key login succeeds from the trusted address. The other network cannot establish TCP 22 |
| T06 | Resolve the Blob hostname on the VM and compare to the Terraform endpoint output | The address matches the endpoint IP in 10.20.4.0/24 |
| T07 | Use the VM identity to upload a unique blob, list it and download it | The downloaded bytes match the original |
| T08 | Compare the same authorized read inside and outside the private network | Private read succeeds and public access is disabled and denied |
| T09 | Run terraform plan -detailed-exitcode | Exit 0 indicates convergence. Investigate exit 2 for changes or 1 for errors |
| T10 | Compare the address lists before and after [migration](../operations/state-management.md) | Empty diff, remote state blob present and plan exit 0 |
| T11 | Test across temporary hosts with verified listeners in an approved environment | Web to app 8080 and app to DB 5432 succeed. Web to DB 5432 fails. Confirm the service works from the allowed source first |
| T12 | Follow the [teardown guide](../deployment/teardown-guide.md) after approval | Workload state empty and Resource Group absent. Separate backend retained as required |

## Automated coverage

From the repository root, run `terraform fmt -check -recursive` and `bash scripts/test-offline.sh`. The runner copies only the local maps, input definitions and test file to a new temporary directory. It exercises six Terraform plan tests without credentials, state or the AzureRM provider. The full T01 provider check is separate.

## Operator reference for T05–T07

The workstation supplies the expected endpoint IP and account name from the workload state. The SSH connection requires independent host fingerprint verification. Commands run from `infrastructure/`.

```bash
bash ../scripts/verify-infrastructure.sh
terraform output -raw blob_endpoint_private_ip
echo
terraform output -raw storage_account_name
echo
ssh -i ~/.ssh/greenfield_lab "azureuser@$(terraform output -raw management_public_ip)"
```

The VM uses the [Azure CLI for Linux](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli-linux). The storage name and endpoint IP come from the workstation outputs.

```bash
read -r -p "Business account: " ACCOUNT
read -r -p "Terraform endpoint IP: " EXPECTED_IP
getent ahostsv4 "$ACCOUNT.blob.core.windows.net" | awk '{print $1}' | sort -u
```

The same VM session verifies the expected address before the write. The transaction uses a unique object name, refuses to overwrite a blob and removes the test object only after the comparison succeeds.

```bash
(
  set -euo pipefail
  actual=$(getent ahostsv4 "$ACCOUNT.blob.core.windows.net" | awk '{print $1}' | sort -u)
  [[ "$EXPECTED_IP" == 10.20.4.* && "$actual" == "$EXPECTED_IP" ]]
  echo 'T06 DNS matches the private endpoint'
  az login --identity --output none
  work=$(mktemp -d)
  blob="greenfield-$(basename "$work").txt"
  args=(--account-name "$ACCOUNT" --container-name business-documents --auth-mode login)
  printf 'GreenField test %s\n' "$blob" > "$work/original"
  az storage blob upload "${args[@]}" --name "$blob" --file "$work/original" --overwrite false -o none
  az storage blob list "${args[@]}" --prefix "$blob" --query '[].name' -o tsv | grep -Fx "$blob"
  az storage blob download "${args[@]}" --name "$blob" --file "$work/copy" -o none
  cmp "$work/original" "$work/copy"
  echo 'T07 matching upload and download'
  az storage blob delete "${args[@]}" --name "$blob" -o none
  rm -f "$work/original" "$work/copy"
  rmdir "$work"
)
```

A failed run may leave the unique test object for inspection. Soft deletion and versioning can retain data after removal.

## Negative controls

For T05, an authentication failure after TCP connects does not demonstrate NSG blocking. For T08, use a separate authorized identity that can list the same container from a private client. Repeat that list operation from a host outside the VNet with public DNS and no private route. Record the network setting and error code. A 403 by itself is inconclusive. Do not export credentials from the VM.

The three workload subnets are empty. T11 requires separately approved temporary hosts, listener checks, firewall review and cleanup. Keep them out of the baseline inventory.

# Identity and subscription selection

I separated the human operator, the management VM and the validation workflow. An interactive operator needs permission to create resources and grant the Blob role. The management VM uses its own system-assigned identity. CI checks run without deployment credentials.

## Operator session

```bash
az login
az account list --query '[].{Name:name,State:state}' -o table
read -r -p "Approved subscription ID: " SUBSCRIPTION
az account set --subscription "$SUBSCRIPTION"
export ARM_SUBSCRIPTION_ID="$(az account show --query id -o tsv)"
test "$ARM_SUBSCRIPTION_ID" = "$SUBSCRIPTION"
```

The selected subscription must match the intended state before any change. The [inventory script](../../scripts/verify-infrastructure.sh) stops if the CLI context differs from the exported subscription. A new shell requires a fresh export. Device-code login is available through `az login --use-device-code` where permitted.

[Authentication decision](../decisions/ADR-005-azure-cli-authentication.md)

# Azure CLI authentication
```bash
az login
# Alternatively: az login --use-device-code
az account list -o table
az account set --subscription YOUR_SUBSCRIPTION_ID
az account show -o table
export ARM_SUBSCRIPTION_ID="$(az account show --query id -o tsv)"
```
Repeat the export in new sessions. Confirm the subscription before every apply or destroy. Never publish account output without redaction.

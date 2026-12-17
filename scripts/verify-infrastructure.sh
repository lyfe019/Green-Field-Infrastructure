#!/usr/bin/env bash
set -euo pipefail
rg=rg-greenfield-prod
az account show --query '{Subscription:name}' -o table
az group show -n "$rg" --query '{Name:name,Location:location}' -o table
az network vnet subnet list -g "$rg" --vnet-name vnet-greenfield-prod -o table
az network nsg list -g "$rg" -o table
for tier in web app db mgmt; do
  az network nsg rule list -g "$rg" --nsg-name "nsg-greenfield-$tier" -o table
done
az vm show -g "$rg" -n vm-greenfield-mgmt --query provisioningState -o tsv
az network private-endpoint show -g "$rg" -n pe-greenfield-blob --query 'privateLinkServiceConnections[].privateLinkServiceConnectionState.status' -o tsv
az storage account list -g "$rg" --query '[].{Name:name,PublicNetwork:publicNetworkAccess}' -o table
printf '\nInventory checks complete; inspect results and run live tests separately.\n'

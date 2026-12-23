#!/usr/bin/env bash
# Read-only live inventory. Inspect locally and redact before sharing.
set -euo pipefail
rg=rg-greenfield-prod
: "${ARM_SUBSCRIPTION_ID:?Select the subscription and export ARM_SUBSCRIPTION_ID first}"
active=$(az account show --query id -o tsv)
if [[ "$active" != "$ARM_SUBSCRIPTION_ID" ]]; then
  echo "CLI and Terraform subscriptions differ. Check the account selection." >&2
  exit 1
fi
echo 'T02 | Resource group'
az group show -n "$rg" --query '{Name:name,Location:location}' -o table
echo 'T03 | Check CIDRs and the last segment of each NSG resource ID'
az network vnet subnet list -g "$rg" --vnet-name vnet-greenfield-prod \
  --query '[].{Subnet:name,Prefix:addressPrefix,Prefixes:addressPrefixes,NSG:networkSecurityGroup.id}' -o json
echo 'T04 | Compare the 12 explicit rules with the security diagram'
for tier in web app db mgmt; do
  echo "nsg-greenfield-$tier"
  az network nsg rule list -g "$rg" --nsg-name "nsg-greenfield-$tier" \
    --query 'sort_by(@,&priority)[].{Rule:name,Priority:priority,Source:sourceAddressPrefix,Destination:destinationAddressPrefix,Port:destinationPortRange,Direction:direction,Protocol:protocol,Access:access}' -o table
done
echo 'T05 | VM provisioning and authentication settings'
az vm show -g "$rg" -n vm-greenfield-mgmt \
  --query '{Provisioned:provisioningState,Identity:identity.type,DisablePassword:osProfile.linuxConfiguration.disablePasswordAuthentication}' -o table
echo 'T06 | Endpoint approval and private DNS configuration'
az network private-endpoint show -g "$rg" -n pe-greenfield-blob \
  --query 'privateLinkServiceConnections[].privateLinkServiceConnectionState.status' -o tsv
zone=privatelink.blob.core.windows.net
az network private-dns link vnet list -g "$rg" -z "$zone" \
  --query '[].{Link:name,Status:virtualNetworkLinkState,Registration:registrationEnabled}' -o table
az network private-dns record-set a list -g "$rg" -z "$zone" \
  --query '[].{Name:name,IPs:aRecords[].ipv4Address}' -o json
echo 'T07/T08 | Account settings'
az storage account list -g "$rg" \
  --query '[].{Name:name,PublicNetwork:publicNetworkAccess,SharedKey:allowSharedKeyAccess,Anonymous:allowBlobPublicAccess,TLS:minimumTlsVersion}' -o table
echo 'Inventory retrieved. Review the values and perform live tests separately.'

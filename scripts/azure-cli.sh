#!/usr/bin/env bash
# Read-only inventory. Run in Azure Cloud Shell or a machine with Azure CLI.
set -euo pipefail
RG="${1:-rg-enterprise-lab-eastus}"
az account show --query '{Subscription:name,Cloud:environmentName}' -o table
az group show -n "$RG" --query '{Name:name,Location:location,Tags:tags}' -o json
az resource list -g "$RG" --query '[].{Name:name,Type:type,Location:location}' -o table
az vm list -g "$RG" --show-details --query '[].{Name:name,PowerState:powerState,PrivateIP:privateIps,PublicIP:publicIps}' -o table

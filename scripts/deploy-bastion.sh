
#!/bin/bash

set -e

RG="rg-enterprise-lab-eastus"
LOCATION="eastus"
VNET="vnet-enterprise"
BASTION="bas-enterprise"
PIP="pip-bastion-enterprise"

TAGS=(
  Environment=Lab
  Project=AzureEnterpriseInfrastructure
  Owner=Nelson
  CostCenter=PersonalLab
  ManagedBy=AzureCLI
)

az extension add --name bastion --upgrade

az network vnet subnet show \
  --resource-group "$RG" \
  --vnet-name "$VNET" \
  --name AzureBastionSubnet \
  --output table

az network public-ip create \
  --resource-group "$RG" \
  --name "$PIP" \
  --location "$LOCATION" \
  --sku Standard \
  --allocation-method Static \
  --tags "${TAGS[@]}"

az network bastion create \
  --name "$BASTION" \
  --resource-group "$RG" \
  --location "$LOCATION" \
  --vnet-name "$VNET" \
  --public-ip-address "$PIP" \
  --sku Basic \
  --tags "${TAGS[@]}"

echo "Bastion deployment complete."

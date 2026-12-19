# Read-only inventory. Requires Azure CLI and an authenticated Azure session.
param([string]$ResourceGroup = 'rg-enterprise-lab-eastus')
$ErrorActionPreference = 'Stop'
az account show --query '{Subscription:name,Cloud:environmentName}' -o table
if ($LASTEXITCODE -ne 0) { throw 'Sign in to Azure CLI before continuing.' }
az group show -n $ResourceGroup --query '{Name:name,Location:location,Tags:tags}' -o json
if ($LASTEXITCODE -ne 0) { throw 'Resource group query failed.' }
az resource list -g $ResourceGroup --query '[].{Name:name,Type:type,Location:location}' -o table
if ($LASTEXITCODE -ne 0) { throw 'Resource inventory query failed.' }
az vm list -g $ResourceGroup --show-details --query '[].{Name:name,PowerState:powerState,PrivateIP:privateIps,PublicIP:publicIps}' -o table
if ($LASTEXITCODE -ne 0) { throw 'VM inventory query failed.' }

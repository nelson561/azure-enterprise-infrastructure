using '../main.bicep'

// Distinct test names and a non-overlapping address plan.
param location = 'eastus'
param vnetName = 'vnet-enterprise-iac'
param vnetPrefix = '10.20.0.0/16'
param webPrefix = '10.20.1.0/24'
param backendPrefix = '10.20.2.0/24'
param bastionPrefix = '10.20.3.0/26'
param webNsgName = 'nsg-web-iac'
param backendNsgName = 'nsg-backend-iac'
param tags = {
  Environment: 'Lab'
  Project: 'AzureEnterpriseInfrastructure'
  Owner: 'Nelson'
  CostCenter: 'PersonalLab'
  ManagedBy: 'Bicep'
}

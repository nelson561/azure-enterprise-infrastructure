// AZ-PRJ-001: isolated network foundation
targetScope = 'resourceGroup'

@description('Azure region for the network resources.')
param location string = resourceGroup().location

@description('Virtual network name.')
param vnetName string

@description('IPv4 address space for the isolated test VNet.')
param vnetPrefix string

@description('Web workload subnet CIDR.')
param webPrefix string

@description('Backend workload subnet CIDR.')
param backendPrefix string

@description('Reserved Azure Bastion subnet CIDR; Bastion itself is not deployed.')
param bastionPrefix string

@description('Web network security group name.')
param webNsgName string

@description('Backend network security group name.')
param backendNsgName string

@description('Governance tags for all taggable resources.')
param tags object

module webSecurity 'modules/security.bicep' = {
  name: 'deploy-web-nsg'
  params: {
    location: location
    nsgName: webNsgName
    adminPort: '22'
    adminSourcePrefix: bastionPrefix
    blockedPeerPrefix: backendPrefix
    tags: tags
  }
}

module backendSecurity 'modules/security.bicep' = {
  name: 'deploy-backend-nsg'
  params: {
    location: location
    nsgName: backendNsgName
    adminPort: '3389'
    adminSourcePrefix: bastionPrefix
    blockedPeerPrefix: webPrefix
    tags: tags
  }
}

module network 'modules/network.bicep' = {
  name: 'deploy-virtual-network'
  params: {
    location: location
    vnetName: vnetName
    vnetPrefix: vnetPrefix
    webPrefix: webPrefix
    backendPrefix: backendPrefix
    bastionPrefix: bastionPrefix
    webNsgId: webSecurity.outputs.nsgId
    backendNsgId: backendSecurity.outputs.nsgId
    tags: tags
  }
}

// Referencing module outputs gives Bicep an implicit dependency:
// NSGs must exist before the network module associates them.
output virtualNetworkId string = network.outputs.vnetId
output subnetIds object = network.outputs.subnetIds
output nsgIds object = {
  web: webSecurity.outputs.nsgId
  backend: backendSecurity.outputs.nsgId
}

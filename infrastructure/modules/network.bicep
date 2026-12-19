// Deploy a VNet and independently managed subnet child resources.
targetScope = 'resourceGroup'

param location string
param vnetName string
param vnetPrefix string
param webPrefix string
param backendPrefix string
param bastionPrefix string
param webNsgId string
param backendNsgId string
param tags object

resource vnet 'Microsoft.Network/virtualNetworks@2024-05-01' = {
  name: vnetName
  location: location
  tags: tags
  properties: {
    addressSpace: {
      addressPrefixes: [
        vnetPrefix
      ]
    }
  }
}

resource web 'Microsoft.Network/virtualNetworks/subnets@2024-05-01' = {
  parent: vnet
  name: 'Web_Subnet'
  properties: {
    addressPrefix: webPrefix
    defaultOutboundAccess: false
    networkSecurityGroup: {
      id: webNsgId
    }
    serviceEndpoints: [
      {
        service: 'Microsoft.Storage'
      }
    ]
  }
}

resource backend 'Microsoft.Network/virtualNetworks/subnets@2024-05-01' = {
  parent: vnet
  name: 'Backend_Subnet'
  properties: {
    addressPrefix: backendPrefix
    defaultOutboundAccess: false
    networkSecurityGroup: {
      id: backendNsgId
    }
  }
  // Sequence subnet operations against the same VNet.
  dependsOn: [
    web
  ]
}

resource bastion 'Microsoft.Network/virtualNetworks/subnets@2024-05-01' = {
  parent: vnet
  name: 'AzureBastionSubnet'
  properties: {
    addressPrefix: bastionPrefix
  }
  dependsOn: [
    backend
  ]
}

output vnetId string = vnet.id
output subnetIds object = {
  web: web.id
  backend: backend.id
  bastion: bastion.id
}

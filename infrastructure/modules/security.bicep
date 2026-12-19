// Reusable NSG module for either workload tier.
targetScope = 'resourceGroup'

param location string
param nsgName string
param adminPort string
param adminSourcePrefix string
param blockedPeerPrefix string
param tags object

resource nsg 'Microsoft.Network/networkSecurityGroups@2024-05-01' = {
  name: nsgName
  location: location
  tags: tags
  properties: {
    securityRules: [
      {
        name: 'Allow-Bastion-Admin'
        properties: {
          description: 'Permit administrative traffic from the reserved Bastion subnet.'
          priority: 100
          direction: 'Inbound'
          access: 'Allow'
          protocol: 'Tcp'
          sourceAddressPrefix: adminSourcePrefix
          sourcePortRange: '*'
          destinationAddressPrefix: '*'
          destinationPortRange: adminPort
        }
      }
      {
        name: 'Deny-Peer-Subnet'
        properties: {
          description: 'Deny inbound traffic from the other workload subnet.'
          priority: 200
          direction: 'Inbound'
          access: 'Deny'
          protocol: '*'
          sourceAddressPrefix: blockedPeerPrefix
          sourcePortRange: '*'
          destinationAddressPrefix: '*'
          destinationPortRange: '*'
        }
      }
      {
        name: 'Deny-Internet-Admin'
        properties: {
          description: 'Deny administrative traffic from the Internet service tag.'
          priority: 300
          direction: 'Inbound'
          access: 'Deny'
          protocol: 'Tcp'
          sourceAddressPrefix: 'Internet'
          sourcePortRange: '*'
          destinationAddressPrefix: '*'
          destinationPortRange: adminPort
        }
      }
    ]
  }
}

output nsgId string = nsg.id

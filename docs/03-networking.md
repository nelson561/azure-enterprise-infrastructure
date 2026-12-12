
# Azure Virtual Networking and Security

## Project Information

- Project: AZ-PRJ-001
- Author: Nelson Presendieu
- Environment: Personal Azure Lab
- Region: East US
- Status: In Progress

## Objective

Implement a segmented Azure virtual network with
subnet-level security controls to support private
Windows and Linux workloads.

## Virtual Network Configuration

| Setting | Value |
|---|---|
| Resource Group | rg-enterprise-lab-eastus |
| Virtual Network | vnet-enterprise |
| Address Space | 10.10.0.0/16 |
| Region | East US |

## Subnet Configuration

| Subnet | CIDR | Usable IPs |
|---|---|---|
| Web_Subnet | 10.10.1.0/24 | 251 |
| Backend_Subnet | 10.10.2.0/24 | 251 |
| AzureBastionSubnet | 10.10.3.0/26 | 59 |

## Network Security Groups

### Web NSG - nsg-web

| Priority | Source | Port | Action |
|---|---|---|---|
| 100 | 10.10.3.0/26 | TCP 22 | Allow |
| 200 | 10.10.2.0/24 | Any | Deny |
| 300 | Internet | TCP 22 | Deny |

### Backend NSG - nsg-backend

| Priority | Source | Port | Action |
|---|---|---|---|
| 100 | 10.10.3.0/26 | TCP 3389 | Allow |
| 200 | 10.10.1.0/24 | Any | Deny |
| 300 | Internet | TCP 3389 | Deny |

## NSG Associations

| Subnet | NSG |
|---|---|
| Web_Subnet | nsg-web |
| Backend_Subnet | nsg-backend |
| AzureBastionSubnet | None |

## Design Rationale

Separate subnets provide logical network segmentation.

NSGs enforce traffic filtering between workloads
and restrict unnecessary administrative access.

Azure Bastion will provide secure SSH and RDP
connectivity in a future deployment phase.

Private workload subnets require an explicit
outbound connectivity solution where needed.

## Evidence

### Virtual Network

![VNet](../screenshots/14-virtual-network.png)

### Subnets

![Subnets](../screenshots/15-subnet-configuration.png)

### Web NSG Rules

![Web NSG](../screenshots/16-web-nsg-rules.png)

### Backend NSG Rules

![Backend NSG](../screenshots/17-backend-nsg-rules.png)

### Web NSG Association

![Association](../screenshots/18-web-nsg-association.png)

### Backend NSG Association

![Association](../screenshots/19-backend-nsg-association.png)

## Configuration Validation

- [ ] Virtual network deployed
- [ ] Three subnets configured
- [ ] Address spaces verified
- [ ] Web NSG configured
- [ ] Backend NSG configured
- [ ] NSG associations verified
- [ ] Required tags verified

## Connectivity Testing

Pending virtual machine deployment.

## Troubleshooting

Document any deployment errors and resolutions.

## Lessons Learned

Document technical concepts learned during
the networking deployment.

## Next Steps

Deploy Linux and Windows virtual machines into
Web_Subnet and Backend_Subnet respectively and
configure secure administrative connectivity.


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

Azure Bastion was deployed for private SSH and RDP administration. Linux SSH passed; Windows RDP and cross-subnet validation require retesting.

Private workload subnets require an explicit
outbound connectivity solution where needed.

## Evidence

### Virtual Network

![VNet](../screenshots/02-virtual-network.png)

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

- [x] Virtual network deployed
- [x] Three subnets configured
- [ ] Address spaces verified
- [x] Web NSG configured
- [x] Backend NSG configured
- [x] NSG associations documented
- [ ] Required tags verified

## Connectivity Testing

Virtual machines have been deployed. See [security test results](../testing/test-results.md) for pass, fail and pending outcomes.

## Troubleshooting

See [INC-001](../troubleshooting/incident-001.md) and [INC-003](../troubleshooting/incident-003.md) for resource placement and outbound connectivity troubleshooting.

## Lessons Learned

- Subnet-level NSGs centralize traffic filtering.
- Successful DNS resolution does not prove HTTPS connectivity.
- Private subnets require an explicit outbound path for services that use public endpoints.

## Next Steps

Retest Windows RDP through Bastion and cross-subnet isolation, and capture effective NSG rules and the final outbound configuration.

# Azure Virtual Machine Deployment

## Project Information

- Project: AZ-PRJ-001
- Author: Nelson Presendieu
- Environment: Personal Azure Lab
- Region: East US
- Status: In Progress

## Objective

Deploy secure Linux and Windows virtual machines
within a segmented Azure virtual network.

Implement private IP addressing, managed identities,
secure administrative authentication and cost controls.

## Linux Virtual Machine

| Setting | Value |
|---|---|
| Name | vm-linux-web01 |
| Resource Group | rg-enterprise-lab-eastus |
| Operating System | Ubuntu Server 24.04 LTS |
| VM Size | Standard_B2s |
| Virtual Network | vnet-enterprise |
| Subnet | Web_Subnet |
| Private IP | 10.10.1.10 |
| IP Allocation | Static |
| Public IP | None |
| Authentication | SSH Public Key |
| OS Disk | Standard SSD LRS |
| Subnet NSG | nsg-web |
| Managed Identity | System-assigned |
| Auto-shutdown | Enabled |

## Windows Virtual Machine

| Setting | Value |
|---|---|
| Name | vm-win-app01 |
| Resource Group | rg-enterprise-lab-eastus |
| Operating System | Windows Server 2022 |
| VM Size | Standard_B2s |
| Virtual Network | vnet-enterprise |
| Subnet | Backend_Subnet |
| Private IP | 10.10.2.10 |
| IP Allocation | Static |
| Public IP | None |
| Authentication | Username and Password |
| OS Disk | Standard SSD LRS |
| Subnet NSG | nsg-backend |
| Managed Identity | System-assigned |
| Auto-shutdown | Enabled |

## Security Controls

- No public IP addresses assigned to virtual machines.
- No public inbound SSH or RDP ports.
- Subnet-level network security groups.
- SSH key authentication for the Linux workload.
- Secure password storage for the Windows workload.
- System-assigned managed identities.
- Administrative access through deployed Azure Bastion; Linux SSH passed, Windows RDP requires retesting.

## Design Rationale

Private IP addressing reduces direct exposure
to the public internet.

Static private IP addresses provide predictable
network addressing for infrastructure management.

Subnet-level NSGs enforce centralized traffic
filtering between workloads.

Managed identities enable authentication to
supported Azure services without requiring stored
application credentials.

## Outbound Connectivity

Explicit outbound connectivity is required for
private workloads to reach public endpoints.

Monitoring telemetry was restored after outbound connectivity troubleshooting. The final egress resource configuration requires inventory verification; see [INC-003](../troubleshooting/incident-003.md).

## Cost Management

- Automatic VM shutdown.
- Manual VM deallocation after lab sessions.
- Standard SSD storage.
- Burstable virtual machine sizes.
- Azure Cost Management budget alerts.
- Regular review of infrastructure spending.

## Evidence

### Linux VM Overview

![Linux VM](../screenshots/20-linux-vm-overview.png)

### Linux Private IP

![Linux IP](../screenshots/21-linux-private-ip.png)

### Windows VM Overview

![Windows VM](../screenshots/22-windows-vm-overview.png)

### Windows Private IP

![Windows IP](../screenshots/23-windows-private-ip.png)

### Linux Managed Identity

![Linux Identity](../screenshots/24-linux-managed-identity.png)

### Windows Managed Identity

![Windows Identity](../screenshots/25-windows-managed-identity.png)

## Deployment Validation

- [x] Linux VM successfully deployed
- [x] Windows VM successfully deployed
- [ ] Correct subnet assignments
- [ ] Static private IP addresses configured
- [x] No public IP addresses assigned
- [x] Managed identities enabled (documented)
- [ ] Auto-shutdown configured
- [ ] Resource tags verified

## Connectivity Testing

Linux SSH through Azure Bastion passed. Windows RDP failed in the recorded security test; see [test results](../testing/test-results.md).

## Troubleshooting

See [INC-002](../troubleshooting/incident-002.md) for the Linux SSH key deployment error and its resolution.

## Lessons Learned

- Azure virtual machine deployment
- VM sizing and burstable workloads
- Managed disks
- Network interfaces
- Static and dynamic private IP addressing
- Managed identities
- SSH authentication
- Azure compute cost management

## Next Steps

Retest RDP and verify the documented VM configuration against the final resource inventory.

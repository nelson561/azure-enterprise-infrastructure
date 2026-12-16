
# Azure Bastion and Secure Administrative Access

## Project Information

- Project: AZ-PRJ-001
- Author: Nelson Presendieu
- Environment: Personal Azure Lab
- Region: East US
- Status: In Progress

## Objective

Implement secure administrative access to private
Linux and Windows virtual machines without exposing
SSH or RDP directly to the public internet.

Validate network segmentation and security controls.

## Azure Bastion Configuration

| Setting | Value |
|---|---|
| Name | bas-enterprise |
| Resource Group | rg-enterprise-lab-eastus |
| Region | East US |
| SKU | Basic |
| Virtual Network | vnet-enterprise |
| Subnet | AzureBastionSubnet |
| Subnet CIDR | 10.10.3.0/26 |
| Public IP | pip-bastion-enterprise |
| Public IP SKU | Standard |
| IP Allocation | Static |

## Administrative Access Configuration

| VM | Private IP | Protocol | Port |
|---|---|---|---|
| vm-linux-web01 | 10.10.1.10 | SSH | 22 |
| vm-win-app01 | 10.10.2.10 | RDP | 3389 |

Neither workload VM requires a public IP address.

## Network Security Configuration

### Web NSG

| Priority | Source | Port | Action |
|---|---|---|---|
| 100 | 10.10.3.0/26 | TCP 22 | Allow |
| 200 | 10.10.2.0/24 | Any | Deny |
| 300 | Internet | TCP 22 | Deny |

### Backend NSG

| Priority | Source | Port | Action |
|---|---|---|---|
| 100 | 10.10.3.0/26 | TCP 3389 | Allow |
| 200 | 10.10.1.0/24 | Any | Deny |
| 300 | Internet | TCP 3389 | Deny |

## Authentication

The Linux virtual machine uses SSH public key
authentication.

The Windows virtual machine uses administrator
credentials stored in a secure password manager.

Authentication credentials and private SSH keys
are excluded from project documentation.

## Design Rationale

Azure Bastion provides secure administrative
connectivity to private Azure virtual machines.

Administrators establish browser-based sessions
without requiring direct public SSH or RDP access
to the workload virtual machines.

Subnet-level NSGs provide centralized network
security and workload segmentation.

The Basic SKU was selected because it supports
the required functionality in East US.

## Linux System Validation

Commands used:

- hostname
- whoami
- ip -br addr
- cat /etc/os-release
- uptime
- free -h
- df -h

## Windows System Validation

Commands used:

- hostname
- whoami
- ipconfig /all
- Get-ComputerInfo
- Get-NetIPAddress

## Security Testing

| Test | Expected Result | Actual Result |
|---|---|---|
| Bastion to Linux SSH | Allowed | Pending |
| Bastion to Windows RDP | Allowed | Pending |
| Linux to Windows RDP | Denied | Pending |
| Windows to Linux SSH | Denied | Pending |
| Network Watcher Bastion traffic | Allowed | Pending |
| Network Watcher cross-subnet traffic | Denied | Pending |

## Outbound Connectivity

Azure Bastion does not provide general outbound
internet connectivity to workload virtual machines.

Outbound internet connectivity was evaluated
separately from administrative access.

Test results: Pending.

## Cost Management

Azure Bastion Basic incurs hourly charges while
the resource remains deployed.

The Bastion resource will be removed after
validation to minimize unnecessary costs.

Virtual machines will be deallocated after
each project session.

## Evidence

### Bastion Deployment

![Bastion Deployment](../screenshots/26-bastion-deployment.png)

### Bastion Overview

![Bastion Overview](../screenshots/27-bastion-overview.png)

### Linux Connection

![Linux SSH](../screenshots/28-linux-bastion-connection.png)

### Linux Validation

![Linux Validation](../screenshots/29-linux-system-validation.png)

### Windows Connection

![Windows RDP](../screenshots/30-windows-bastion-connection.png)

### Windows Validation

![Windows Validation](../screenshots/31-windows-system-validation.png)

### Network Segmentation

![Linux Connectivity Test](../screenshots/32-linux-to-windows-test.png)

![Windows Connectivity Test](../screenshots/33-windows-to-linux-test.png)

### Network Watcher

![Denied Traffic](../screenshots/34-network-watcher-denied.png)

![Allowed Traffic](../screenshots/35-network-watcher-allowed.png)

## Troubleshooting

Document any connection failures, authentication
issues, NSG misconfigurations and their resolutions.

## Lessons Learned

- Azure Bastion deployment
- Secure SSH and RDP connectivity
- Private virtual machine administration
- NSG traffic filtering
- Azure Network Watcher
- Network segmentation validation
- Linux and Windows system verification
- Cloud infrastructure cost management

## Deployment Validation

- [ ] Azure Bastion deployed
- [ ] Linux SSH connection successful
- [ ] Windows RDP connection successful
- [ ] Private IP addresses verified
- [ ] NSG segmentation validated
- [ ] Network Watcher tests completed
- [ ] Outbound connectivity evaluated
- [ ] Screenshots uploaded
- [ ] Documentation completed
- [ ] Paid Bastion resources cleaned up

## Next Steps

Implement Azure Storage, managed identity
authentication, Azure RBAC and storage access
conditions.

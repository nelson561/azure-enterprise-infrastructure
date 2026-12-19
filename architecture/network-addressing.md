# Azure Enterprise Infrastructure - Network Addressing Plan

## 1. Project Information

- **Project ID:** AZ-PRJ-001
- **Project Name:** Enterprise Azure Infrastructure Deployment
- **Author:** Nelson Presendieu
- **Environment:** Lab
- **Region:** East US
- **Status:** Planning
- **Version:** 1.0

---

## 2. Resource Inventory

The following resources are planned for deployment within 
the Azure enterprise infrastructure environment.

| Resource Type | Resource Name | Purpose |
|---|---|---|
| Resource Group | rg-enterprise-lab-eastus | Centralized resource management |
| Virtual Network | vnet-enterprise | Private network infrastructure |
| Web Subnet | snet-web | Linux web server workloads |
| Backend Subnet | snet-backend | Windows application workloads |
| Bastion Subnet | AzureBastionSubnet | Dedicated Bastion infrastructure |
| Network Security Group | nsg-web | Protect web subnet |
| Network Security Group | nsg-backend | Protect backend subnet |
| Linux Virtual Machine | vm-linux-web01 | Linux web server |
| Windows Virtual Machine | vm-win-app01 | Windows application server |
| Azure Bastion | bas-enterprise | Secure SSH and RDP access |
| Storage Account | stenterpriselab<suffix> | Blob storage and access control |
| Log Analytics Workspace | law-enterprise | Centralized log collection |
| Recovery Services Vault | rsv-enterprise | Backup and recovery |
| Action Group | ag-enterprise-alerts | Monitoring notifications |
| Budget | budget-enterprise-lab | Azure cost monitoring |

---

## 3. Network Addressing Plan

### Virtual Network

| Configuration | Value |
|---|---|
| Name | vnet-enterprise |
| Address Space | 10.10.0.0/16 |
| Region | East US |
| Resource Group | rg-enterprise-lab-eastus |
| Total IP Addresses | 65,536 |

### Subnet Configuration

| Subnet Name | Address Range | Usable Azure IPs | Purpose |
|---|---|---:|---|
| snet-web | 10.10.1.0/24 | 251 | Linux web workloads |
| snet-backend | 10.10.2.0/24 | 251 | Windows application workloads |
| AzureBastionSubnet | 10.10.3.0/26 | 59 | Dedicated Azure Bastion |

Azure reserves five IP addresses in each subnet.

The remaining virtual network address space is reserved 
for future infrastructure expansion.

---

## 4. Virtual Machine IP Address Plan

| Virtual Machine | Subnet | Proposed Private IP | Public IP |
|---|---|---|---|
| vm-linux-web01 | snet-web | 10.10.1.10 | None |
| vm-win-app01 | snet-backend | 10.10.2.10 | None |

Private IP addresses will be configured as static through 
the Azure network interface configuration.

Neither virtual machine will have a public IP address.

---

## 5. Network Security Plan

| Source | Destination | Protocol | Port | Action |
|---|---|---|---|---|
| AzureBastionSubnet | Linux VM | TCP | 22 | Allow |
| AzureBastionSubnet | Windows VM | TCP | 3389 | Allow |
| Internet | Linux VM | TCP | 22 | Deny |
| Internet | Windows VM | TCP | 3389 | Deny |
| Web Subnet | Backend Subnet | Any | Unapproved ports | Deny |
| Backend Subnet | Web Subnet | Any | Unapproved ports | Deny |

Explicit NSG rules will be configured to restrict 
unnecessary traffic between workload subnets.

Azure default NSG rules will be reviewed during deployment.

Administrative access will be provided through Azure Bastion.

Outbound connectivity will be designed to support operating 
system updates, monitoring agents and required Azure services.

---

## 6. Resource Tagging Strategy

| Tag Name | Value |
|---|---|
| Environment | Lab |
| Project | AzureEnterpriseInfrastructure |
| Owner | Nelson |
| CostCenter | PersonalLab |
| ManagedBy | AzurePortal |

Tags will support resource identification, organization 
and cost management.

---

## 7. Architecture Design Decisions

### Network Segmentation
Separate subnets will isolate web and backend workloads 
and provide greater control over network traffic.

### Private Virtual Machines
Public IP addresses will not be assigned to virtual 
machines to reduce unnecessary internet exposure.

### Secure Administrative Access
Azure Bastion will provide secure SSH and RDP connectivity 
without exposing administrative ports to the internet.

### Network Security Groups
NSGs will control approved inbound and outbound traffic 
at the subnet level.

### Scalability
A /16 virtual network address space provides room for 
additional subnets and future infrastructure expansion.

### Cost Management
Resources will be deployed only when required for testing.
A proposed $50 budget will be configured with spending alerts.

The budget is an alerting mechanism, not a hard spending cap.

---

## 8. Deployment Checklist

- [ ] Create resource group
- [ ] Configure resource tags
- [ ] Configure Azure budget
- [ ] Create virtual network
- [ ] Create web subnet
- [ ] Create backend subnet
- [ ] Create Bastion subnet if required
- [ ] Create network security groups
- [ ] Configure network security rules
- [ ] Associate NSGs with subnets
- [ ] Deploy Linux virtual machine
- [ ] Deploy Windows virtual machine
- [ ] Verify private IP assignments
- [ ] Configure Azure Bastion
- [ ] Configure required outbound connectivity
- [ ] Validate network connectivity
- [ ] Document deployment results

---

## 9. Validation Plan

- [ ] Verify virtual network address space
- [ ] Verify subnet address ranges
- [ ] Confirm there are no overlapping address ranges
- [ ] Confirm NSG associations
- [ ] Confirm virtual machines have no public IP addresses
- [ ] Validate SSH connectivity through Bastion
- [ ] Validate RDP connectivity through Bastion
- [ ] Verify unauthorized traffic is blocked
- [ ] Verify required outbound connectivity
- [ ] Review effective network security rules

---

## 10. Architecture Diagram

![Azure Enterprise Architecture](architecture-diagram.png)

---

## 11. Design Notes

This document preserves the original network design and deployment checklist. Refer to [networking configuration](../docs/03-networking.md) for implementation status and [test results](../testing/test-results.md) for actual validation outcomes.

Resource configurations may change based on Azure regional 
availability, subscription limitations and pricing.

If Azure Bastion Developer is selected, the dedicated 
AzureBastionSubnet is not required and the administrative 
access rules will be adjusted accordingly.

---

## 12. Revision History

| Version | Date | Description | Author |
|---|---|---|---|
| 1.0 | 2026-12-10 | Initial network architecture plan | Nelson Presendieu |

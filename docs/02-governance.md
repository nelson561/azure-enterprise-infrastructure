
# Azure Governance and Resource Management

## Objective
Establish centralized resource management,
access control and governance for the Azure
enterprise infrastructure environment.

## Resource Group

| Setting | Value |
|---|---|
| Name | rg-enterprise-lab-eastus |
| Region | East US |
| Environment | Lab |

## Resource Tagging

| Tag | Value |
|---|---|
| Environment | Lab |
| Project | AzureEnterpriseInfrastructure |
| Owner | Nelson |
| CostCenter | PersonalLab |
| ManagedBy | AzurePortal |

## Design Rationale
A dedicated resource group simplifies infrastructure
management, access control, governance and cleanup.

Resource tags support resource identification,
ownership tracking and cost organization.

## Evidence

![Resource Group](../screenshots/03-resource-group.png)

![Resource Tags](../screenshots/04-resource-group-tags.png)


## Identity and Access Management

### Test User

| Setting | Value |
|---|---|
| Display Name | Cloud Support User |
| Username | cloudsupport01 |
| User Type | Member |
| Directory Role | None |
| Account Status | Enabled |

A non-administrative test identity was created
to validate least-privilege access.

### Security Group

| Setting | Value |
|---|---|
| Group Name | sg-azure-lab-readers |
| Group Type | Security |
| Membership Type | Assigned |
| Intended Access | Read-only |
| Member | Cloud Support User |

A dedicated security group provides centralized
management of permissions rather than assigning
access individually to each employee.

### Design Rationale

Group-based access management improves scalability,
simplifies administration and supports the principle
of least privilege.

### Evidence

![Entra Test User](../screenshots/05-entra-test-user.png)

![Security Group](../screenshots/06-security-group.png)

### Role-Based Access Control

Pending implementation.

### Access Validation

- [ ] Verify group membership
- [ ] Verify Reader role assignment
- [ ] Verify authorized read operations
- [ ] Verify unauthorized write operations


## Resource Locks
Pending implementation.

## Azure Policy
Pending implementation.

## Validation Results
Pending testing.


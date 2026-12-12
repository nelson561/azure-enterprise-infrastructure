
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


## Role-Based Access Control

| Configuration | Value |
|---|---|
| Security Principal | sg-azure-lab-readers |
| Role | Reader |
| Scope | rg-enterprise-lab-eastus |

## Design Rationale
Access is assigned at the resource group scope
to implement least privilege.

The Reader role provides management-plane read
permissions without granting resource modification
or deletion permissions.

Role assignments are group-based to simplify
access administration.

## Validation
A separate non-administrative test account is used
to verify authorized and unauthorized operations.

## Evidence
![RBAC Assignment](../screenshots/07-reader-role-assignment.png)


### Access Validation

- [ ] Verify group membership
- [ ] Verify Reader role assignment
- [ ] Verify authorized read operations
- [ ] Verify unauthorized write operations


## Resource Locks

| Setting | Value |
|---|---|
| Lock Name | lock-enterprise-delete-protection |
| Lock Type | CanNotDelete |
| Scope | Enterprise resource group |

## Purpose
Protect infrastructure from accidental deletion.

## Validation
A temporary resource group is used to verify that
a Delete lock prevents management-plane deletion
even when the administrator has sufficient RBAC
permissions.

## Cleanup Considerations
Resource locks must be reviewed and removed
when authorized infrastructure cleanup is required.
## Azure Policy

| Setting | Value |
|---|---|
| Assignment | policy-require-environment-tag |
| Definition | Require a tag on resources |
| Scope | Enterprise resource group |
| Required Tag | Environment |

## Purpose
Enforce consistent resource tagging and improve
governance compliance across the environment.

## Validation
- [ ] Policy assignment created
- [ ] Untagged resource deployment denied
- [ ] Tagged resource deployment successful
- [ ] Temporary test resources removed

## Lessons Learned
Azure RBAC determines what operations a principal
is authorized to perform.

Azure Policy evaluates whether resource
configurations comply with organizational rules.



Commit message: Enforce resource tagging standards with Azure Policy

Step 9 — Update your GitHub work log
Open your existing logs/work-log.md and append this section.

## Session 002 - Governance and Resource Management

Date:
Duration:
Status:

### Objectives
- Configure Azure cost management
- Create enterprise resource group
- Implement resource tagging
- Create Entra ID test identities
- Configure group-based RBAC
- Implement resource locks
- Configure Azure Policy

### Completed Tasks
-

### Resources Created
-

### Validation Results
-

### Problems Encountered
-

### Troubleshooting & Resolutions

### 1. Azure Policy Not Enforcing
- **Issue:** Azure Policy was assigned but not enforcing rules.
- **Cause:** Policy enforcement was disabled.
- **Resolution:** Enabled enforcement in the policy assignment.
- **Status:** Resolved ✅

### 2. Unable to Delete Virtual Network (VNet)
- **Issue:** Azure prevented VNet deletion.
- **Cause:** An inherited resource lock at the Resource Group scope.
- **Resolution:** Removed the resource lock from the Resource Group.
- **Status:** Resolved ✅

### Concepts Learned
- Azure RBAC and scope inheritance
- Least-privilege access
- Microsoft Entra security groups
- Resource locks
- Azure Policy
- Cost governance

### Azure Spending
Actual spending:

### Next Session
Virtual network deployment, subnet configuration
and network security groups.

## Validation Results
Pending testing.


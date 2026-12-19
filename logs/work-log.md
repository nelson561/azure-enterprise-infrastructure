# Project Work Log

## Session 001 - Project Planning

Date: December 10, 2026
Duration:
Status:

### Today's Objectives
- Organize project workspace
- Define business requirements
- Establish naming conventions
- Design Azure architecture

### Completed Tasks
-

### Problems Encountered
Azure Policy was assigned but not enforcing rules.
Azure prevented VNet deletion.

-

### Solutions Implemented
Enabled enforcement in the policy assignment
 Removed the resource lock from the Resource Group.
-

### What I Learned
Policy enforcement was disabled
An inherited resource lock at the Resource Group scope.
-

### Resources Created
None - Planning phase

### Azure Spending
$0, assuming no new deployments

### Next Session
- Configure Azure budget
- Create resource group
- Configure resource tags
- Implement RBAC
- Test resource locks

- 
## Session 002 - Governance and Resource Management

Date: December 11, 2026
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

### Troubleshooting and Resolution
-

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

## Progress Update — December 19, 2026

This consolidated entry records completed project work reported through this date, rather than estimating session durations or actual costs.

- Configured the enterprise resource group, tagging, governance, identity and group-based access controls.
- Deployed the virtual network, segmented subnets, NSGs, Linux and Windows VMs, and Bastion; validated private Linux SSH.
- Tested managed identity and container-scoped storage authorization: archive returned HTTP 200, media returned HTTP 403.
- Resolved Azure Monitor Agent policy and outbound connectivity incidents; verified heartbeat and Syslog ingestion.
- Configured alerting and received an email notification.
- Configured Azure Backup protection, performed a separate VM recovery exercise, and uploaded recovery evidence.

Outstanding: Windows RDP and network isolation retests; final IAM tests; correlate the fired alert with email delivery; verify original/recovered checksums and recovery duration; confirm egress resource inventory and actual spending.

Next phase: final validation and a separate Bicep automation exercise. See [validation checklist](../testing/validation-checklist.md) and [automation roadmap](../infrastructure/README.md).

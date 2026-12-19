# AZ-PRJ-001 — Enterprise Azure Infrastructure Deployment

## Project Status

**In Progress — Infrastructure deployed, monitoring validated and VM recovery exercise documented**

Remaining work: close outstanding security validation tests, confirm end-to-end alert and recovery integrity evidence, and complete infrastructure-as-code automation.

## Project Overview

This project simulates the deployment and administration of enterprise cloud infrastructure using Microsoft Azure.

The objective is to design, deploy, secure, monitor and maintain a cloud environment while applying enterprise governance, least-privilege access, cost management and operational best practices.

## Business Scenario

A small organization needs to migrate its infrastructure to Azure while maintaining:

- Infrastructure availability
- Secure administrative access
- Identity and access management
- Network isolation
- Centralized monitoring
- Data protection and recovery
- Cost control
- Operational visibility

## Technologies

| Category | Technologies |
|---|---|
| Compute | Azure Virtual Machines, Ubuntu Linux, Windows Server |
| Networking | Azure Virtual Network, Subnets, NSGs, Azure Bastion |
| Identity | Microsoft Entra ID, Managed Identities |
| Security | Azure RBAC, Azure ABAC |
| Governance | Azure Policy, Resource Tags |
| Storage | Azure Blob Storage |
| Monitoring | Azure Monitor, Log Analytics, Azure Monitor Agent |
| Alerting | Data Collection Rules, KQL, Action Groups |
| Administration | Azure Portal, Azure CLI, ARM REST API |
| Backup and Recovery | Azure Backup, Recovery Services Vault |

## Project Objectives

- [x] Design infrastructure architecture
- [x] Configure resource groups and governance
- [x] Deploy virtual networks and subnets
- [x] Configure network security
- [x] Deploy Linux virtual machines
- [x] Deploy Windows virtual machines
- [x] Configure secure administrative access through Azure Bastion
- [x] Implement Azure RBAC
- [x] Configure managed identities
- [x] Deploy Azure Blob Storage
- [x] Implement and validate Azure ABAC
- [x] Configure Azure Monitor Agent
- [x] Configure Log Analytics and Data Collection Rules
- [x] Validate heartbeat and Syslog ingestion
- [x] Configure alert rules and Action Groups
- [x] Verify email notification delivery
- [x] Configure backup and recovery
- [x] Perform a separate VM recovery exercise
- [ ] Record final checksum comparison and measured recovery time
- [ ] Resolve failed and pending network security tests
- [ ] Implement infrastructure as code with Bicep
- [ ] Complete final infrastructure validation
- [ ] Complete technical documentation

## Architecture

![Azure Architecture](architecture/architecture-diagram.png)

## Resource Inventory

| Resource Type | Resource Name |
|---|---|
| Resource Group | rg-enterprise-lab-eastus |
| Virtual Network | vnet-enterprise |
| Linux Virtual Machine | vm-linux-web01 |
| Windows Virtual Machine | vm-win-app01 |
| Azure Bastion | bas-enterprise |
| Network Security Groups | nsg-web, nsg-backend |
| Storage Account | stenterpriselab561 |
| Log Analytics Workspace | law-enterprise-lab-eastus |
| Data Collection Rule | dcr-enterprise-linux-eastus |
| Action Group | ag-enterprise-it-ops |
| Alert Rule | alert-linux-application-failure |
| Recovery Services Vault | rsv-enterprise-lab-eastus |
| Backup Policy | bp-enterprise-linux-daily |
| Restore test target | vm-linux-web01-restored (temporary) |

## Implementation Phases

### Phase 1 — Governance

- Created the enterprise resource group
- Implemented resource tagging standards
- Configured Azure Policy to enforce required tags

### Phase 2 — Networking

- Configured virtual networks and isolated subnets
- Implemented Network Security Groups
- Configured private virtual machine access through Azure Bastion
- Investigated and resolved outbound connectivity issues

### Phase 3 — Compute

- Deployed Ubuntu Linux and Windows Server virtual machines
- Configured secure SSH authentication
- Enabled a system-assigned managed identity

### Phase 4 — Identity and Access Management

- Configured Microsoft Entra identities and security groups
- Implemented Azure RBAC
- Applied least-privilege access principles

### Phase 5 — Storage Security

- Deployed Azure Blob Storage
- Assigned Storage Blob Data Reader permissions
- Implemented attribute-based access control
- Validated authorized and unauthorized container access
- Tested managed identity authentication using Azure REST APIs

### Phase 6 — Monitoring and Alerting

- Created a Log Analytics workspace
- Deployed Azure Monitor Agent
- Configured a Data Collection Rule
- Validated heartbeat and Linux Syslog ingestion
- Created KQL queries for incident investigation
- Configured Azure Monitor alert rules
- Configured Action Group email notifications

### Phase 7 — Backup and Disaster Recovery

Status: Implemented; recovery exercise documented, final evidence review pending.

- Configured a Recovery Services vault and daily backup policy
- Protected the Linux VM and performed a separate VM restoration exercise
- Uploaded recovery job, restored VM and data validation screenshots
- Documented recovery objectives and checksum validation procedure
- Pending: record matching original/recovered checksums and measured recovery time

### Phase 8 — Final Validation and Infrastructure as Code

Status: Bicep templates authored; compilation and live deployment validation pending.

- Retest failed and pending network/security controls
- Confirm the alert instance and backup integrity evidence
- Author reusable Bicep network and security modules for a separate lab resource group (complete)
- Run deployment validation and what-if before provisioning
- Document cost and cleanup checks

See [automation roadmap](infrastructure/README.md).

## Monitoring Architecture

```mermaid
flowchart TD
    VM[Private Linux VM] --> AMA[Azure Monitor Agent]
    DCR[Data Collection Rule] -. Configuration .-> AMA
    AMA --> LAW[Log Analytics Workspace]
    LAW --> Alert[Azure Monitor Alert Rule]
    Alert --> AG[Action Group]
    AG --> Email[Email Notification]
```

## Testing and Validation

| Validation Test | Result |
|---|---|
| Bastion Linux SSH | PASS |
| Bastion Windows RDP | FAIL — retest required |
| Network Watcher cross-subnet isolation | FAIL — retest required |
| Managed identity authentication | PASS |
| Authorized blob container access | PASS |
| Unauthorized blob container access | PASS |
| Azure Policy-compliant agent deployment | PASS |
| Azure Monitor Agent service | PASS |
| Data Collection Rule association | PASS |
| Heartbeat ingestion | PASS |
| Linux Syslog ingestion | PASS |
| KQL application error detection | PASS |
| Email notification delivery | PASS |
| End-to-end alert firing | Confirmation Pending |
| Azure Backup configuration | Implemented |
| Separate VM restore exercise | Documented; evidence uploaded |
| SHA-256 comparison and measured RTO | Pending evidence review |

## Troubleshooting and Incident Management

Technical incidents encountered during deployment were investigated using structured troubleshooting methods.

| Incident | Root Cause | Resolution |
|---|---|---|
| VM deployment validation failure | Missing SSH public key parameter | Configured the required SSH public key |
| Storage account access failure | Incorrect storage account name | Corrected storage account configuration |
| Azure Monitor Agent deployment failure | Required Azure Policy tag missing | Deployed extension using a policy-compliant ARM REST API request |
| Azure Monitor connectivity failure | Missing working outbound connectivity | Restored outbound communication and verified heartbeat ingestion |

See [INC-001: incorrect resource group](troubleshooting/incident-001.md), [INC-002: SSH key validation](troubleshooting/incident-002.md), and [INC-003: monitoring deployment and connectivity](troubleshooting/incident-003.md).

Detailed incident reports include:

- Observed symptoms
- Diagnostic commands
- Root cause analysis
- Corrective actions
- Validation results
- Preventive recommendations

## Project Documentation

| Area | Document |
|---|---|
| Planning | [Project planning](docs/01-project-planning.md) |
| Design | [Network addressing](architecture/network-addressing.md) · [Design decisions](architecture/design-decisions.md) |
| Governance | [Governance and RBAC](docs/02-governance.md) |
| Networking | [Network configuration](docs/03-networking.md) |
| Compute | [VM deployment](docs/04-virtual-machines.md) |
| Secure administration | [Azure Bastion](docs/07-secure-access.md) |
| Storage | [Managed identity and ABAC](docs/08-storage-access.md) |
| Monitoring | [Monitoring and alerting](docs/05-monitoring.md) |
| Recovery | [Backup and recovery](docs/06-backup-recovery.md) |
| Validation | [Test results](testing/test-results.md) · [Final checklist](testing/validation-checklist.md) |
| Cost | [Budget](costs/budget-management.md) · [Cost tracking](costs/cost-estimates.md) · [Cleanup checklist](costs/cleanup.md) |
| Operations | [Work log](logs/work-log.md) · [Automation roadmap](infrastructure/README.md) |

## Cost Management

- Project budget: $50
- Resource tags for cost classification
- Pay-as-you-go resource deployment
- Virtual machine deallocation when not in use
- Cleanup of temporary billable networking resources
- Monitoring of Azure consumption charges

## Key Skills Demonstrated

- Azure Cloud Administration
- Cloud Infrastructure Deployment
- Virtual Network Administration
- Identity and Access Management
- Azure Governance
- Role-Based Access Control
- Attribute-Based Access Control
- Managed Identity Authentication
- Azure Monitor and Log Analytics
- Kusto Query Language
- Azure Backup and recovery testing
- Cloud Networking Troubleshooting
- ARM REST API Operations
- Incident Management
- Technical Documentation

## Lessons Learned

- Successful deployment does not guarantee operational connectivity.
- Private virtual machines require an appropriate outbound connectivity method.
- Azure Policy can prevent noncompliant resource deployments.
- Managed identities reduce dependency on stored credentials.
- RBAC and ABAC can work together to enforce least-privilege access.
- Centralized monitoring improves operational visibility and incident response.
- Troubleshooting should follow a structured, evidence-based approach.

## Author

**Nelson Presendieu**

IT Support Professional | Azure Cloud Administration

## Disclaimer

This project is a personal Azure lab designed to simulate enterprise infrastructure and operational scenarios.

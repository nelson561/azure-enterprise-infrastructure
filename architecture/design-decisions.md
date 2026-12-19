# Azure Infrastructure Design Decisions

## Project: AZ-PRJ-001
## Status: Implemented design; final validation in progress
## Author: Nelson Presendieu

### Decision 001 - Network Segmentation

Decision:
Deploy separate subnets for web and backend workloads.

Reason:
Improve security, control traffic between workloads,
reduce blast radius and support future scalability.

### Decision 002 - Private Virtual Machines

Decision:
Deploy virtual machines without public IP addresses.

Reason:
Reduce internet exposure and prevent unnecessary
exposure of administrative ports.

### Decision 003 - Azure Bastion

Decision:
Use Azure Bastion for administrative connectivity.

Reason:
Provide secure SSH and RDP access using private IP
addresses without directly exposing administrative ports.

### Decision 004 - Network Security Groups

Decision:
Associate NSGs with each workload subnet.

Reason:
Enforce traffic filtering, least privilege and
controlled communication between workloads.

### Decision 005 - Resource Group Organization

Decision:
Deploy related infrastructure into a dedicated
resource group.

Reason:
Simplify resource management, RBAC, governance,
cost tracking and resource lifecycle management.

### Decision 006 - Centralized Monitoring

Decision:
Implement Azure Monitor, Log Analytics, KQL,
alert rules and Action Groups.

Reason:
Improve operational visibility, identify infrastructure
problems and notify administrators of incidents.

### Decision 007 - Backup and Recovery

Decision:
Implement Azure Backup using a Recovery Services vault.

Reason:
Protect virtual machine data, maintain recovery points
and validate recovery capabilities through restore testing.

## Validation

The core architecture is deployed. Final validation is tracked in [test results](../testing/test-results.md) and the [validation checklist](../testing/validation-checklist.md). Network isolation and Windows RDP still require retesting.

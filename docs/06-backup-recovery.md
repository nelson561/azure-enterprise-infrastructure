# AZ-PRJ-001 — Azure Backup and Disaster Recovery

## 1. Project Information

| Field | Details |
|---|---|
| Project | Enterprise Azure Infrastructure Deployment |
| Engineer | Nelson Presendieu |
| Phase | 10 — Backup and Disaster Recovery |
| Environment | Personal Azure Lab |
| Region | East US |
| Source VM | vm-linux-web01 |
| Recovery Services Vault | rsv-enterprise-lab-eastus |

## 2. Objective

Implement Azure Backup to protect an enterprise Linux virtual machine and validate disaster recovery capabilities by restoring a virtual machine from an existing recovery point.

The objective is to demonstrate infrastructure recovery, data protection, backup administration and recovery validation without affecting the original virtual machine.

## 3. Business Scenario

An organization requires a disaster recovery strategy to protect critical infrastructure against accidental deletion, operating system corruption and infrastructure failures.

Azure Backup provides centralized backup management, automated backup scheduling, recovery point retention and virtual machine recovery.

## 4. Architecture

```mermaid
flowchart TD
    VM[Private Linux VM] --> Backup[Azure Backup]
    Policy[Backup Policy] --> Backup
    Backup --> Vault[Recovery Services Vault]
    Vault --> RP[Recovery Point]
    RP --> RestoredVM[Restored Linux VM]
    RestoredVM --> Validation[Data Integrity Validation]
    Bastion[Azure Bastion] --> VM
    Bastion --> RestoredVM
```

## 5. Resource Inventory

| Resource | Configuration |
|---|---|
| Resource Group | rg-enterprise-lab-eastus |
| Virtual Network | vnet-enterprise |
| Subnet | Web_Subnet |
| Original VM | vm-linux-web01 |
| Recovery Services Vault | rsv-enterprise-lab-eastus |
| Backup Policy | bp-enterprise-linux-daily |
| Restore Target | vm-linux-web01-restored |
| Administrative Access | Azure Bastion |

## 6. Recovery Services Vault Deployment

A Recovery Services vault was deployed to centrally manage virtual machine backups, backup policies, recovery points and restoration operations.

### Intended Configuration

| Setting | Value |
|---|---|
| Region | East US |
| Storage Redundancy | Locally Redundant Storage (LRS) |
| Public Network Access | Deny |
| Environment | Lab |

LRS was recommended to minimize backup storage costs within the personal lab environment.

Public network access was intended to be disabled for this Azure VM backup exercise; confirm the deployed setting before final sign-off.

### Recovery Services Vault Evidence

![Recovery Services Vault Overview](../screenshots/rsv-enterprise-lab-eastus.png)

## 7. Backup Policy Configuration

A backup policy was created to automate virtual machine backups and define recovery point retention.

### Intended Backup Policy

| Setting | Value |
|---|---|
| Policy Name | bp-enterprise-linux-daily |
| Backup Frequency | Daily |
| Policy Type | Standard, if supported |
| Daily Retention | 7 Days |
| Instant Restore Retention | 2 Days |

The actual retention settings, storage redundancy and public network access should be verified against the deployed policy and vault. A separate policy configuration screenshot has not yet been uploaded.

The backup policy establishes a consistent backup schedule and determines how long recovery points remain available.

## 8. Enable Virtual Machine Backup

Backup protection was configured for vm-linux-web01 using the existing Recovery Services vault and backup policy.

### Implementation Steps

1. Navigate to the original virtual machine.
2. Select Backup.
3. Select the existing Recovery Services vault.
4. Assign the backup policy.
5. Enable backup protection.
6. Monitor backup job progress.

### Backup Protection Evidence

![Virtual Machine Backup Protection](../screenshots/vm-backup-protection.png)

## 9. Prepare Recovery Validation Data

A test file was created on the original Linux VM to validate whether data could be successfully recovered.

### Create Test File

```bash
echo "AZ-PRJ-001 Backup and Recovery Validation" > ~/recovery-test.txt
```

### Verify File Contents

```bash
cat ~/recovery-test.txt
```

### Generate SHA-256 Checksum

```bash
sha256sum ~/recovery-test.txt
```

The SHA-256 checksum establishes a baseline that can be compared against the recovered file.

Matching checksums demonstrate that the recovered file contains the same data as the original file.

## 10. Perform On-Demand Backup

An on-demand backup was initiated to create a recovery point containing the validation file.

### Procedure

1. Navigate to the protected virtual machine.
2. Select Backup Now.
3. Configure the recovery point retention date.
4. Initiate the backup.
5. Monitor the backup operation in Backup Jobs.
6. Select a completed recovery point for the restore operation.

## 11. Virtual Machine Recovery

A disaster recovery exercise was performed by restoring the protected virtual machine to a separate VM.

The original virtual machine was not selected for replacement.

### Restore Configuration

| Setting | Value |
|---|---|
| Restore Type | Create New Virtual Machine |
| Original VM | vm-linux-web01 |
| Restore Target | vm-linux-web01-restored |
| Resource Group | rg-enterprise-lab-eastus |
| Virtual Network | vnet-enterprise |
| Subnet | Web_Subnet |
| Region | East US |

### Restore Procedure

1. Open the Recovery Services vault.
2. Navigate to Backup Items.
3. Select Azure Virtual Machine.
4. Select the protected source VM.
5. Select Restore VM.
6. Select an available recovery point.
7. Choose Create New Virtual Machine.
8. Configure the recovery target.
9. Initiate the restoration.
10. Monitor the restore operation.

### Restore Job Evidence

![Successful Restore Job](../screenshots/08-restore-job-success.png)

## 12. Restored Virtual Machine

The recovery workflow creates a separate virtual machine from an existing Azure Backup recovery point.

This approach allows recovery testing without overwriting the original workload.

### Restored Virtual Machine Evidence

![Restored Virtual Machine Overview](../screenshots/09-restored-vm-overview.png)

## 13. Recovery Data Validation

After the virtual machine was restored, the validation procedure was to connect through Azure Bastion and verify the existence and integrity of the recovery test file.

### Verify Recovered File

```bash
cat ~/recovery-test.txt
```

Expected output:

```text
AZ-PRJ-001 Backup and Recovery Validation
```

### Verify Data Integrity

```bash
sha256sum ~/recovery-test.txt
```

The recovered checksum must match the original checksum to confirm successful data integrity validation.

### Recovery Validation Evidence

![Recovery Data Validation](../screenshots/10-recovery-data-validation.png)

## 14. Validation Matrix

The recovery exercise was reported complete and the following screenshots were uploaded. File presence is documented; exact screenshot contents, matching checksum values and elapsed recovery time still require final review. The vault overview screenshot is the vault evidence; `recovery-services-vault.png` is byte-identical to the restore-job screenshot and is retained without a misleading vault caption.

| Validation Test | Evidence |
|---|---|
| Recovery Services Vault Deployment | Vault Screenshot |
| Backup Policy Creation | Policy Configured |
| VM Backup Protection | Protection Screenshot |
| VM Restore Operation | Restore Job Screenshot |
| Restored Virtual Machine | Restored VM Screenshot |
| Recovered File | Data Validation Screenshot |
| SHA-256 Integrity Verification | Pending: record original and restored checksums |
| Original VM Preservation | Separate restore target documented; verify original remains intact |

## 15. Recovery Objectives

### Recovery Point Objective (RPO)

RPO defines the maximum acceptable amount of data loss, measured in time.

A daily backup policy aims to provide a recovery point approximately every 24 hours when scheduled backups succeed.

### Recovery Time Objective (RTO)

RTO defines the maximum acceptable amount of time required to restore a workload following a failure.

The achieved recovery time should be measured from restore initiation through successful recovery validation. Actual elapsed time has not been recorded here.

This lab demonstrates VM-level recovery. It does not represent a complete multi-region disaster recovery implementation.

## 16. Security Considerations

- Original virtual machine protected against accidental overwrite.
- Recovery performed using a separate virtual machine.
- Private infrastructure architecture maintained.
- Azure Bastion used for secure administrative access.
- Required Azure governance tags applied.
- Public network exposure minimized.
- SHA-256 data integrity validation procedure documented; final matching values pending.

## 17. Cost Management

The following cost management practices were incorporated into the recovery design:

- Limited backup retention.
- Locally redundant backup storage recommended.
- Temporary restored virtual machine used for recovery testing.
- Plan to remove temporary restored resources after validation and preserve required backup data.
- Preservation of the original virtual machine and required backups.
- Monitoring Azure backup storage and compute costs.

## 18. Lessons Learned

- Creating a backup does not guarantee successful recovery.
- Recovery procedures must be tested regularly.
- Recovery Services vaults provide centralized backup administration.
- Backup policies control backup frequency and retention.
- Recovery points provide historical restoration capabilities.
- Restoring to a separate VM reduces operational risk.
- Data integrity validation is essential after recovery.
- RPO and RTO are important disaster recovery metrics.
- Backup resources can generate costs independently of VM compute charges.

## 19. Skills Demonstrated

- Azure Backup
- Recovery Services Vaults
- Azure Backup Policies
- Azure Virtual Machines
- Recovery Point Management
- Disaster Recovery
- Backup Job Monitoring
- Virtual Machine Restoration
- Linux Administration
- SHA-256 Data Integrity Validation
- Azure Bastion
- Cloud Security
- Azure Governance
- Cost Management
- Technical Documentation

## 20. References

- [Azure VM Backup](https://learn.microsoft.com/en-us/azure/backup/quick-backup-vm-portal)
- [Recovery Services Vault Configuration](https://learn.microsoft.com/en-us/azure/backup/backup-create-recovery-services-vault)
- [Azure Virtual Machine Restoration](https://learn.microsoft.com/en-us/azure/backup/backup-azure-arm-restore-vms)
- [Azure Backup Best Practices](https://learn.microsoft.com/en-us/azure/backup/guidance-best-practices)

---

**Author:** Nelson Presendieu

**Project:** AZ-PRJ-001 — Enterprise Azure Infrastructure Deployment

# Infrastructure Validation Results

## Network and Security

Original security test outcomes are retained; failures and pending tests must not be treated as successful.

| Test ID | Test | Expected | Result |
|---|---|---|---|
| SEC-001 | Bastion to Linux — SSH | Allow | Pass |
| SEC-002 | Bastion to Windows — RDP | Allow | Fail |
| SEC-003 | Linux to Windows — RDP | Deny | Pending |
| SEC-004 | Windows to Linux — SSH | Deny | Pending |
| SEC-005 | Network Watcher — Bastion traffic | Allow | Pass |
| SEC-006 | Network Watcher — Cross-subnet traffic | Deny | Fail |
| SEC-007 | Linux has no public IP | Verified | Pass |
| SEC-008 | Windows has no public IP | Verified | Pass |

## Identity and Storage

| Test ID | Test | Expected | Observed |
|---|---|---|---|
| IAM-001 | VM managed identity token acquisition | Success | Pass |
| STO-001 | Read archive/report.txt | HTTP 200 | Pass — HTTP 200 |
| STO-002 | Read media/media.txt | Denied | Pass — HTTP 403 AuthorizationPermissionMismatch |
| IAM-002 | Non-admin Reader read/write tests | Read allowed; write denied | Pending |

See [storage access](../docs/08-storage-access.md).

## Monitoring and Notification

| Test ID | Test | Observed |
|---|---|---|
| MON-001 | Policy-compliant AMA deployment | Pass — Succeeded |
| MON-002 | AMA service and DCR association | Pass — active and associated |
| MON-003 | Heartbeat ingestion | Pass — records from Linux VM |
| MON-004 | Syslog test events | Pass — two simulated application errors |
| MON-005 | Email delivery | Pass — recipient confirmed |
| MON-006 | Fired alert correlated with email | Pending |
| MON-007 | Final outbound resource inventory | Pending |

See [monitoring implementation](../docs/05-monitoring.md) and [INC-003](../troubleshooting/incident-003.md).

## Backup and Recovery

| Test ID | Test | Status |
|---|---|---|
| BAK-001 | Recovery vault, policy and protection | Implemented; protection evidence uploaded |
| BAK-002 | Restore to separate VM | Exercise documented; restore job and VM screenshots uploaded |
| BAK-003 | Recovery test file | Validation screenshot uploaded; review exact results |
| BAK-004 | Matching SHA-256 values | Pending evidence review |
| BAK-005 | Original VM unaffected | Verify original and new target separately |
| BAK-006 | Measured restore-to-validation time | Pending |

See [backup and recovery](../docs/06-backup-recovery.md).

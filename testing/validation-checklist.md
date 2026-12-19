# Final Infrastructure Validation Checklist

**Status:** In progress. Use this checklist with the [test results](test-results.md). A failed test must be retested before marking it complete.

## Recorded successes

- [x] Core infrastructure deployed
- [x] Private Linux SSH through Bastion
- [x] No public IPs on original workload VMs (recorded tests)
- [x] Managed identity authentication
- [x] Archive read permitted and media read denied
- [x] Azure Policy-compliant monitoring extension deployment
- [x] Heartbeat and Syslog ingestion
- [x] Email receipt confirmed
- [x] Backup protection and recovery exercise documented

## Required closeout

- [ ] Retest Windows RDP through Bastion (SEC-002).
- [ ] Retest Linux-to-Windows RDP and Windows-to-Linux SSH denial (SEC-003/004).
- [ ] Correct and retest Network Watcher cross-subnet isolation (SEC-006).
- [ ] Use the test Reader identity to confirm authorized reads and denied writes (IAM-002).
- [ ] Confirm the final outbound configuration and effective security rules.
- [ ] Capture the fired alert instance correlated with the notification (MON-006).
- [ ] Verify actual vault redundancy, backup policy/retention and latest recovery point.
- [ ] Review restore job and restored VM evidence; confirm the original remains intact.
- [ ] Record original and restored SHA-256 values and compare them (BAK-004).
- [ ] Record achieved restore-to-validation time (BAK-006).
- [ ] Upload missing security evidence or explicitly document why it is unavailable.
- [ ] Verify final resource inventory and actual costs.
- [ ] Review screenshots and files for sensitive information before making the repo public.
- [ ] Complete Bicep validation in a separate lab scope (see [roadmap](../infrastructure/README.md)).
- [ ] Review and execute the authorized [cleanup checklist](../costs/cleanup.md).

## Acceptance

The project is complete when the outstanding validation items are satisfied or explicitly documented as limitations, the evidence is linked, and remaining billable resources are understood. Do not claim tests passed merely because resources were deployed.

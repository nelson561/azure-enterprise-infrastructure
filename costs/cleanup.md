# Controlled Lab Cleanup

Use this checklist after recovery and final validation. These are proposed manual actions, not evidence that resources have been deleted.

## Before changes

- [ ] Confirm the subscription and resource group.
- [ ] Record remaining resources, dependencies, costs, and the recovery evidence.
- [ ] Preserve required backups, keys, documentation, and the original workload.
- [ ] Check resource locks, policies, backup retention, and any soft-delete requirements.

## Reduce ongoing costs

- [ ] Deallocate original workload VMs when not being used.
- [ ] After recovery validation, identify the temporary restored VM by name and confirm it is not the original protected VM.
- [ ] Remove the temporary restored VM and only its confirmed unused dependent disks, NICs and other resources when authorized.
- [ ] Decide whether Bastion and the outbound connectivity resources are still required; review what will lose connectivity before removal.
- [ ] Review Log Analytics ingestion, alerts, storage, backup charges, and persistent disks.

## Final teardown (only when authorized)

- [ ] Confirm which recovery points and source data must be retained.
- [ ] Review Azure Backup protection and vault dependencies before any changes; do not delete protection data solely to reduce cost without explicit approval.
- [ ] Remove only the specific locks necessary for approved cleanup.
- [ ] Check for resources shared with other environments before deleting a resource group or shared network.
- [ ] Verify residual resources and review Cost Management again after charges settle.

No destructive commands are provided intentionally. Deallocation does not eliminate all Azure charges.

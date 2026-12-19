# Cost Tracking and Estimates

## Budget

The project target is $50. The [budget configuration](budget-management.md) defines alerts at 50%, 80% and 100%. A budget is not an automatic spending cap.

## Cost components

| Component | Estimation basis | Actual cost |
|---|---|---|
| Virtual machines | VM size, region, running hours | Not recorded |
| Managed disks | Provisioned disk type and capacity | Not recorded |
| Azure Bastion | SKU and resource lifetime | Not recorded |
| Explicit egress (if deployed) | Gateway lifetime, data processed, public IP | Not recorded |
| Log Analytics | Billable ingestion and retention | Not recorded |
| Alerts | Applicable rule and notification charges | Not recorded |
| Azure Backup | Protected instance and backup storage | Not recorded |
| Restore test | Temporary VM, disks and related resources | Not recorded |
| Blob Storage | Capacity and transactions | Not recorded |

Use the [Azure Pricing Calculator](https://azure.microsoft.com/pricing/calculator/) for East US estimates and Azure Cost Management for actual subscription usage. Record the date, currency and assumptions for every estimate; prices and usage can change.

## Review process

1. Open Cost Management > Cost analysis and select the subscription or lab resource group.
2. Group costs by resource and service; check any lab-related resources outside the group.
3. Record the period, actual accrued cost and forecast.
4. Identify resources continuing to accrue charges when VMs are deallocated.
5. Follow the [cleanup checklist](cleanup.md) for resources that are no longer required.

No verified expenditure total has been recorded in this repository.

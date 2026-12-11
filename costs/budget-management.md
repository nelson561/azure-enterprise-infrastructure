
# Azure Cost Management

## Objective
Establish financial governance and monitor Azure
spending throughout the infrastructure project.

## Budget Configuration

| Setting | Value |
|---|---|
| Budget Name | budget-enterprise-lab |
| Scope | Subscription |
| Monthly Budget | $50 |
| First Alert | 50% - $25 |
| Second Alert | 80% - $40 |
| Third Alert | 100% - $50 |

## Cost Control Strategy
- Monitor spending through Azure Cost Management.
- Deallocate virtual machines when not in use.
- Delete unnecessary billable resources.
- Review infrastructure costs after each session.
- Remove lab resources after project completion.

## Important Considerations
Azure budgets provide spending notifications but do
not automatically prevent additional charges.

## Validation
- [ ] Budget successfully created
- [ ] Alert thresholds configured
- [ ] Email recipient configured

## Evidence
![Budget Configuration](../screenshots/02-budget-configuration.png)

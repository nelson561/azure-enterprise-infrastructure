
# INC-001 - Virtual Network in Incorrect Resource Group

## Incident Information

- Incident ID: INC-001
- Project: AZ-PRJ-001
- Reported By: Nelson Presendieu
- Date: December 14, 2026
- Severity: Low
- Category: Azure Resource Management
- Status: Open

## Incident Description

During preparation for the virtual machine deployment,
the enterprise virtual network was discovered in an
incorrect resource group.

The virtual network did not match the intended
resource organization documented in the project
architecture.

## Affected Resource

| Setting | Value |
|---|---|
| Resource | vnet-enterprise |
| Resource Type | Virtual Network |
| Expected Resource Group | rg-enterprise-lab-eastus |
| Actual Resource Group | To be recorded |
| Region | East US |

## Impact Assessment

- Infrastructure configuration did not match the
  approved architecture.
- Resource organization was inconsistent.
- Resource group-level governance controls may not
  have applied as intended.
- Resource group-scoped RBAC and Azure Policy
  assignments required verification.

## Root Cause Analysis

The virtual network was deployed into an incorrect
resource group during the networking deployment phase.

The resource group selection was not sufficiently
verified before or immediately after deployment.

## Resolution Plan

1. Identify the current resource group.
2. Review associated resources and dependencies.
3. Review applicable resource locks.
4. Validate resource move eligibility.
5. Move the virtual network to the intended
   resource group if supported.
6. Verify subnet configurations.
7. Verify NSG associations.
8. Verify tags, RBAC and policy compliance.
9. Update infrastructure documentation.

## Resolution Validation

- [ ] Virtual network in correct resource group
- [ ] Address space remains unchanged
- [ ] All subnets remain configured
- [ ] NSG associations verified
- [ ] Resource tags verified
- [ ] Governance controls verified
- [ ] Architecture documentation updated

## Preventive Measures

- Verify subscription and resource group before
  every deployment.
- Review deployment settings before selecting Create.
- Validate resource placement after deployment.
- Maintain an accurate Azure resource inventory.
- Consider infrastructure as code to reduce
  manual configuration errors.

## Lessons Learned

Correct resource placement is essential for
consistent Azure governance, access management,
cost tracking and infrastructure organization.

Post-deployment validation should include both
technical configuration and governance compliance.

## Evidence

### Before Remediation

![Incorrect Resource Group](../screenshots/INC-001-before.png)

### After Remediation

![Correct Resource Group](../screenshots/INC-001-after.png)

## Final Resolution

Pending remediation and validation.


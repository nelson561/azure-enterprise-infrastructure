# Next Phase: Infrastructure as Code with Bicep

**Status:** Planned — no Bicep deployment has been performed yet.

## Goal

Demonstrate that the manually deployed infrastructure can be reproduced using version-controlled, parameterized Azure infrastructure as code.

## Safe scope

Use a separate test resource group, such as `rg-enterprise-iac-test-eastus`, rather than modifying the existing lab. Confirm subscription, policy, tags, region and budget before deployment.

Start with low-cost control-plane resources: a virtual network, web/backend subnets and network security groups. Do not deploy VMs, Bastion, NAT Gateway, public IPs, or monitoring/backup resources by default. Add paid components only after review.

## Proposed repository layout

```text
infrastructure/
  README.md
  main.bicep
  parameters/
    lab.bicepparam
  modules/
    network.bicep
    security.bicep
```

The Bicep files above are planned deliverables, not existing implementations.

## Implementation checklist

- [ ] Confirm final resource inventory and reconcile the architecture.
- [ ] Create reusable, parameterized network/NSG modules.
- [ ] Apply required governance tags to supported resources.
- [ ] Run Bicep compilation and Azure deployment validation.
- [ ] Review deployment what-if and estimate costs before deployment.
- [ ] Deploy to the separate test resource group and confirm required resources.
- [ ] Document deployment output and compare to the original design.
- [ ] Retest security rules, record limitations, and clean up authorized test resources.

## Evidence to capture

- Bicep compilation and validation output.
- Deployment what-if output and review.
- Resource inventory and deployed network configuration.
- Security rules and test results.
- Cleanup confirmation.

See [networking](../docs/03-networking.md), [governance](../docs/02-governance.md), and the [validation checklist](../testing/validation-checklist.md).

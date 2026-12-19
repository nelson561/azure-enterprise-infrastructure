# Bicep Deployment Evidence

**Status:** Pending — do not mark a test passed until actual output confirms it.

| ID | Validation | Expected result | Actual |
|---|---|---|---|
| IAC-001 | Template and parameter compilation | No compilation errors | Pending |
| IAC-002 | Azure deployment validation | Succeeded | Pending |
| IAC-003 | Initial what-if | Only expected isolated network resources | Pending |
| IAC-004 | Deployment | Succeeded in rg-enterprise-iac-test-eastus | Pending |
| IAC-005 | VNet/subnets | Expected CIDRs and subnet names | Pending |
| IAC-006 | NSG associations and rules | Correct NSGs and rule priorities | Pending |
| IAC-007 | Tags | Required tag values on supported resources | Pending |
| IAC-008 | Repeat what-if | No unexpected changes | Pending |
| IAC-009 | Cost/cleanup | No unexpected billable resources; disposition recorded | Pending |

Suggested screenshot names (capture actual output before adding links):

- `iac-01-bicep-build.png`
- `iac-02-deployment-validation.png`
- `iac-03-what-if.png`
- `iac-04-deployment-succeeded.png`
- `iac-05-vnet-subnets.png`
- `iac-06-nsg-rules.png`
- `iac-07-governance-tags.png`
- `iac-08-repeat-what-if.png`

Redact identifiers, emails and credentials where necessary before uploading evidence to the public repository. Record real outputs and limitations; this network-only deployment does not prove actual packet flow between VMs.

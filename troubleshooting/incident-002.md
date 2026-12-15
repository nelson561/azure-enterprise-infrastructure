
# INC-002 - Missing SSH Public Key Parameter

## Incident Information

- Incident ID: INC-002
- Project: AZ-PRJ-001
- Reported By: Nelson Presendieu
- Date: December 14, 2026
- Severity: Low
- Category: Azure Compute Deployment
- Status: Resolved

## Incident Description

During the deployment of the Ubuntu Linux virtual
machine, Azure deployment validation failed due
to a missing adminPublicKey parameter.

SSH public key authentication was selected, but
the required public key was not successfully
passed to the deployment template.

## Affected Resource

| Setting | Value |
|---|---|
| Resource | vm-linux-web01 |
| Resource Type | Virtual Machine |
| Resource Group | rg-enterprise-lab-eastus |
| Region | East US |
| Authentication | SSH Public Key |

## Error Message

Missing required parameter: adminPublicKey.

## Impact

- Linux virtual machine deployment was blocked.
- Compute infrastructure implementation was delayed.
- Deployment validation could not be completed.

## Investigation

1. Reviewed the Azure Activity Log.
2. Identified the deployment validation operation.
3. Reviewed the deployment validation error.
4. Identified the missing adminPublicKey parameter.
5. Investigated the SSH authentication configuration.

## Root Cause Analysis

The Azure deployment template did not receive
the required SSH public key parameter during
virtual machine creation.

The underlying reason the original key was not
passed to the template was not confirmed.

## Resolution

The issue was resolved by generating an SSH key
as a separate Azure resource and selecting the
existing key during virtual machine deployment.

### Resolution Steps

1. Navigated to Azure Portal.
2. Searched for SSH keys.
3. Created a new Azure SSH key resource.
4. Generated a new SSH key pair.
5. Downloaded and securely stored the private key.
6. Returned to the Linux VM deployment wizard.
7. Selected SSH public key authentication.
8. Selected "Use a key stored in Azure."
9. Selected the newly generated SSH key.
10. Retried the virtual machine deployment.

## Resolution Validation

- [x] Missing parameter identified
- [x] SSH key generated separately
- [x] Existing SSH key added to deployment
- [ ] Successful VM provisioning verified
- [ ] SSH connectivity verified through Azure Bastion

## Preventive Measures

- Generate SSH keys before VM deployment.
- Verify authentication parameters before deployment.
- Maintain an organized SSH key inventory.
- Review deployment validation errors before retrying.
- Store private keys in a secure location.
- Never publish private keys to GitHub.

## Lessons Learned

- Azure Resource Manager deployment validation.
- Azure Activity Log investigation.
- SSH public and private key authentication.
- Azure SSH key resource management.
- Deployment parameter troubleshooting.
- Secure Linux virtual machine provisioning.


## Final Resolution

Generating an SSH key separately in Azure and
referencing the existing key during virtual machine
creation resolved the missing adminPublicKey issue.

Final provisioning and SSH connectivity verification
must be recorded after testing.


# Azure Storage Access — Managed Identity and ABAC

## Objective

Allow the private Linux workload to read approved archive data without storing storage account keys or access tokens, while denying access to the separate media container.

## Configuration

| Resource | Configuration |
|---|---|
| VM | vm-linux-web01 |
| Managed identity | System-assigned |
| Storage account | stenterpriselab561 |
| Permitted data | archive/report.txt |
| Restricted data | media/media.txt |
| Authorization | Storage Blob Data Reader with an access condition (Azure ABAC) |
| Network access | Web_Subnet storage service endpoint |

The network path permits communication with the storage service, while the identity's role and condition determine whether the requested data operation is authorized. The exact role assignment condition and scope should be captured in final validation.

## Troubleshooting

The initial request referenced an incorrect storage account name, resulting in a resource-not-found error. After correcting the account name, the VM could authenticate using its managed identity. An earlier test allowed both containers; the final test confirmed the intended least-privilege behavior.

The Azure CLI installation on the private VM stalled because outbound HTTPS connectivity was unavailable. Python's standard library and the Azure Instance Metadata Service allowed the storage authorization test to proceed without installing the CLI.

## Validation (December 18, 2026)

From the Linux VM, obtain a short-lived storage audience token using the Instance Metadata Service and make authenticated HTTPS requests to the blob endpoints. Never print the access token or commit it to GitHub.

| Test | Observed result |
|---|---|
| Managed identity authentication | SUCCESS |
| archive/report.txt | HTTP 200 — ALLOWED |
| media/media.txt | HTTP 403 — AuthorizationPermissionMismatch |

The successful archive read and rejected media read demonstrate the intended access boundary for this test identity.

## Evidence

![Storage containers](../screenshots/37-storage-containers.png)

![Archive blob](../screenshots/38-archive-blob.png)

![Media blob](../screenshots/39-media-blob.png)

## Lessons learned

- Network access and authorization are separate controls.
- Managed identities avoid persistent application credentials.
- RBAC grants operations, while a role assignment condition can constrain applicable access.
- Test both positive and negative authorization cases.

See [test results](../testing/test-results.md).

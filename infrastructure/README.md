# Phase 8 — Infrastructure as Code with Azure Bicep

**Status:** Templates authored; compilation, Azure validation and live deployment pending.

## Objective

Reproduce the original manually designed Azure network using reusable, parameterized Bicep modules and Azure CLI. The test deployment is isolated from the existing enterprise lab.

## Scope and architecture

| Resource | Test configuration |
|---|---|
| Resource group | rg-enterprise-iac-test-eastus |
| Region | East US |
| Virtual network | vnet-enterprise-iac — 10.20.0.0/16 |
| Web subnet | Web_Subnet — 10.20.1.0/24 |
| Backend subnet | Backend_Subnet — 10.20.2.0/24 |
| Reserved Bastion subnet | AzureBastionSubnet — 10.20.3.0/26 |
| NSGs | nsg-web-iac, nsg-backend-iac |
| Tags | Environment, Project, Owner, CostCenter, ManagedBy |

The original VNet uses 10.10.0.0/16; this test uses 10.20.0.0/16 and distinct resource names as an additional isolation measure. Confirm no conflicts with any other networks before deployment. The workload subnets disable default outbound access. The web subnet includes the Microsoft.Storage service endpoint, as in the original lab. This does not deploy a storage account or grant access to existing storage.

```mermaid
flowchart TD
    Main[main.bicep] --> Web[security module: Web NSG]
    Main --> Back[security module: Backend NSG]
    Web --> Net[network module]
    Back --> Net
    Net --> VNet[VNet 10.20.0.0/16]
    VNet --> WS[Web 10.20.1.0/24]
    VNet --> BS[Backend 10.20.2.0/24]
    VNet --> Reserved[Reserved Bastion 10.20.3.0/26]
```

No VMs, public IPs, paid Bastion host, NAT Gateway, log workspace, or backup resources are included. The dedicated Bastion subnet is a reservation only. The original resource-group-scoped policy is not automatically copied into the test group. Tags are included explicitly on each supported resource; applicable inherited policies still apply.

## Files

| File | Purpose |
|---|---|
| [main.bicep](main.bicep) | Entry point; parameters, module wiring and outputs |
| [modules/security.bicep](modules/security.bicep) | Reusable NSG and inbound rule definition |
| [modules/network.bicep](modules/network.bicep) | VNet, subnet configuration and NSG associations |
| [parameters/lab.bicepparam](parameters/lab.bicepparam) | Environment settings and required tags |
| [evidence/README.md](evidence/README.md) | Test and screenshot checklist |

The two security module instances define priority 100 administrative allow from the reserved Bastion subnet (SSH for web; RDP for backend), priority 200 deny from the opposite workload subnet, and priority 300 deny internet administrative traffic. These mirror the original documented rules, not a new claim that connectivity tests have passed. Azure default NSG rules still apply to traffic not matched by custom rules.

## Deployment procedure (Azure Cloud Shell — Bash)

Run from the repository root after checking out the reviewed template branch or main after merge. Do not point these commands at the original resource group.

### 1. Verify subscription and compile locally

```bash
az account show --query '{Subscription:name,State:state}' -o table
az version
az bicep version
az bicep build --file infrastructure/main.bicep --outfile /tmp/az-prj-001-network.json
az bicep build-params --file infrastructure/parameters/lab.bicepparam --outfile /tmp/az-prj-001-parameters.json
```

Both compilation commands must succeed before creating resources. The generated JSON is temporary and should not be committed.

### 2. Create an isolated resource group

```bash
RG=rg-enterprise-iac-test-eastus
az group exists --name "$RG"
```

If the command returns true, inspect the existing group and stop if it contains resources unrelated to this exercise. If it returns false, create the group:

```bash
az group create --name "$RG" --location eastus --tags \
  Environment=Lab Project=AzureEnterpriseInfrastructure \
  Owner=Nelson CostCenter=PersonalLab ManagedBy=Bicep
```

### 3. Validate and preview

```bash
az deployment group validate --resource-group "$RG" \
  --parameters infrastructure/parameters/lab.bicepparam

az deployment group what-if --resource-group "$RG" \
  --parameters infrastructure/parameters/lab.bicepparam
```

Review the output before proceeding. Expect the test NSGs, VNet, and subnets only (plus deployment metadata). Investigate any unexpected replacement, deletion, modification, or billable resource. Validation and what-if do not establish data-plane connectivity.

### 4. Apply only after reviewing what-if

```bash
az deployment group create --resource-group "$RG" \
  --name deploy-enterprise-network \
  --parameters infrastructure/parameters/lab.bicepparam \
  --mode Incremental
```

### 5. Review resource inventory and verify configuration

```bash
az deployment group show -g "$RG" -n deploy-enterprise-network \
  --query properties.provisioningState -o tsv

az resource list -g "$RG" -o table

az network vnet subnet list -g "$RG" --vnet-name vnet-enterprise-iac \
  --query '[].{Subnet:name,Prefix:addressPrefix,DefaultOutbound:defaultOutboundAccess,NSG:networkSecurityGroup.id}' -o json

for nsg in nsg-web-iac nsg-backend-iac; do
  az network nsg rule list -g "$RG" --nsg-name "$nsg" -o table
done

az resource list -g "$RG" --query '[].{Name:name,Tags:tags}' -o json

az deployment group what-if --resource-group "$RG" \
  --parameters infrastructure/parameters/lab.bicepparam
```

Review the second preview for unexpected changes after deployment. Document any provider-normalized properties. Configuration validation does not replace connectivity tests with actual workloads.

### 6. Capture evidence and review cleanup

Use [the evidence checklist](evidence/README.md). Verify the new test group and its resources before any deletion. Do not remove the original lab group, source VM, or backups. See [controlled cleanup](../costs/cleanup.md).

## Completion checklist

- [x] Author parameterized Bicep entry point and network/NSG modules.
- [x] Configure governance tags and independent test address plan.
- [ ] Compile template and parameter file.
- [ ] Verify Azure deployment validation.
- [ ] Review what-if preview.
- [ ] Deploy into the isolated resource group.
- [ ] Verify deployed network, subnet, NSG and tag configuration.
- [ ] Review repeat what-if and record evidence.
- [ ] Review costs and authorize appropriate cleanup.

## References

- [Deploy Bicep files with Azure CLI](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/deploy-cli)
- [Bicep CLI commands](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/bicep-cli)
- [Azure VNet and subnet Bicep reference](https://learn.microsoft.com/en-us/azure/templates/microsoft.network/2024-05-01/virtualnetworks/subnets)
- [Azure NSG Bicep reference](https://learn.microsoft.com/en-us/azure/templates/microsoft.network/2024-05-01/networksecuritygroups)

No live Azure deployment has been conducted as part of authoring these files. The original lab's outstanding validation tests remain tracked in [test results](../testing/test-results.md).

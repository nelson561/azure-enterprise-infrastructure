# INC-003 — Azure Monitor Agent Deployment and Connectivity Failure

## Incident Information

| Field | Details |
|---|---|
| Project | AZ-PRJ-001 — Enterprise Azure Infrastructure |
| Engineer | Nelson Presendieu |
| Date | December 18, 2026 |
| Environment | Lab |
| Region | East US |
| Category | Cloud Operations, Governance and Networking |
| Status | Heartbeat Ingestion Restored |
| Impact | Virtual machine telemetry unavailable in Log Analytics |

---

## 1. Incident Summary

During the configuration of Azure Monitor for a private Linux virtual machine, the Log Analytics workspace failed to receive monitoring data.

Troubleshooting identified two separate issues:

1. Azure Policy prevented the Azure Monitor Agent extension from being deployed because the required resource tag was missing.
2. The virtual machine lacked working outbound HTTPS connectivity to Azure Monitor.

The issues were investigated and addressed while maintaining the security and governance requirements of the enterprise environment.

---

## 2. Affected Resources

| Resource | Name |
|---|---|
| Resource Group | rg-enterprise-lab-eastus |
| Virtual Network | vnet-enterprise |
| Subnet | Web_Subnet |
| Virtual Machine | vm-linux-web01 |
| Operating System | Ubuntu 24.04 |
| Log Analytics Workspace | law-enterprise-lab-eastus |
| Data Collection Rule | dcr-enterprise-linux-eastus |
| Monitoring Agent | AzureMonitorLinuxAgent |
| Authentication | System-Assigned Managed Identity |

---

## 3. Architecture

```mermaid
flowchart TD
    Admin[Administrator] --> Bastion[Azure Bastion]
    Bastion --> VM[Private Linux VM]
    VM --> AMA[Azure Monitor Agent]
    DCR[Data Collection Rule] -. Configuration .-> AMA
    AMA --> NAT[Explicit Outbound Connectivity]
    NAT --> Monitor[Azure Monitor]
    Monitor --> LAW[Log Analytics Workspace]
    LAW --> KQL[KQL Queries and Alerts]
```

---

## 4. Initial Symptoms

The following KQL queries returned no results:

```kusto
Syslog
| take 20
```

```kusto
Heartbeat
| take 20
```

The absence of monitoring records initiated an investigation into:

- Azure Monitor Agent installation
- Data Collection Rule association
- Network connectivity
- Azure Policy restrictions
- Log ingestion

---

## 5. Troubleshooting Phase 1 — Agent Installation

### Diagnostic Command

The following command was executed on the Linux VM:

```bash
sudo systemctl status azuremonitoragent --no-pager
```

### Observed Output

```text
Unit azuremonitoragent.service could not be found.
```

### Findings

The Azure portal was inspected under:

Virtual Machine > Extensions + applications

No extensions were installed.

This indicated that Azure Monitor Agent had not been successfully deployed.

---

## 6. Troubleshooting Phase 2 — Azure Policy Violation

### Attempted Installation

The following command was executed from Azure Cloud Shell:

```bash
az vm extension set \
  --name AzureMonitorLinuxAgent \
  --publisher Microsoft.Azure.Monitor \
  --vm-name vm-linux-web01 \
  --resource-group rg-enterprise-lab-eastus \
  --enable-auto-upgrade true
```

### Observed Error

```text
RequestDisallowedByPolicy

Resource: AzureMonitorLinuxAgent

Policy Assignment:
policy-require-environment-tag

Policy Definition:
Require a tag on resources
```

### Root Cause

An Azure Policy assignment required newly deployed resources to contain an Environment tag.

The standard Azure CLI extension deployment command did not provide a tags parameter.

Consequently, Azure Policy denied the deployment request.

### Corrective Action

Instead of disabling Azure Policy, the extension was deployed using the Azure Resource Manager REST API with the required resource tags.

---

## 7. Policy-Compliant Deployment

### Existing Resource Group Tags

```bash
az group show \
  --name rg-enterprise-lab-eastus \
  --query tags \
  --output json
```

### Output

```json
{
  "CostCenter": "PersonalLab",
  "Environment": "Lab",
  "ManagedBy": "AzurePortal",
  "Owner": "Nelson",
  "Project": "AzureEnterpriseInfrastructure"
}
```

### Deployment Script

Executed from Azure Cloud Shell:

```bash
RG="rg-enterprise-lab-eastus"
VM="vm-linux-web01"

VM_ID=$(az vm show \
  -g "$RG" \
  -n "$VM" \
  --query id -o tsv)

REGION=$(az vm show \
  -g "$RG" \
  -n "$VM" \
  --query location -o tsv)

TAGS=$(az group show \
  -n "$RG" \
  --query tags -o json)

VERSION=$(az vm extension image list \
  --location "$REGION" \
  --publisher Microsoft.Azure.Monitor \
  --name AzureMonitorLinuxAgent \
  --latest \
  --query '[0].version' -o tsv | cut -d. -f1-2)

BODY=$(jq -n \
  --arg region "$REGION" \
  --arg version "$VERSION" \
  --argjson tags "$TAGS" \
  '{
    location: $region,
    tags: $tags,
    properties: {
      publisher: "Microsoft.Azure.Monitor",
      type: "AzureMonitorLinuxAgent",
      typeHandlerVersion: $version,
      autoUpgradeMinorVersion: true,
      enableAutomaticUpgrade: true
    }
  }')

az rest --method put \
  --url "https://management.azure.com${VM_ID}/extensions/AzureMonitorLinuxAgent?api-version=2024-11-01" \
  --body "$BODY"
```

### Deployment Verification

```bash
az vm extension list \
  --resource-group "$RG" \
  --vm-name "$VM" \
  --output table
```

### Results

| Property | Result |
|---|---|
| Extension | AzureMonitorLinuxAgent |
| Provisioning State | Succeeded |
| Publisher | Microsoft.Azure.Monitor |
| Version | 1.46 |
| Automatic Minor Upgrades | Enabled |

The extension was successfully deployed without disabling or bypassing Azure Policy.

---

## 8. Troubleshooting Phase 3 — DCR Association

The Data Collection Rule association was validated using the following Azure CLI command:

```bash
VM_ID=$(az vm show \
  -g rg-enterprise-lab-eastus \
  -n vm-linux-web01 \
  --query id -o tsv)

az monitor data-collection rule association list-by-resource \
  --resource "$VM_ID" \
  --output table
```

### Results

| Component | Status |
|---|---|
| Data Collection Rule | dcr-enterprise-linux-eastus |
| Association | dcr-enterprise-linux-eastus-association |
| Validation | Passed |

This confirmed that the virtual machine was correctly associated with the Data Collection Rule.

---

## 9. Troubleshooting Phase 4 — Agent Status

The following command was executed directly on the Linux VM through Azure Bastion:

```bash
systemctl is-active azuremonitoragent
```

### Observed Output

```text
active
```

This confirmed that Azure Monitor Agent was installed and running.

However, Log Analytics was still not receiving heartbeat records.

---

## 10. Troubleshooting Phase 5 — Network Connectivity

### HTTPS Connectivity Test

```bash
curl -vI --connect-timeout 5 --max-time 10 \
https://global.handler.control.monitor.azure.com
```

### Observed Output

```text
Host global.handler.control.monitor.azure.com:443 was resolved.

Failed to connect to global.handler.control.monitor.azure.com
port 443: Timeout was reached.

curl: (28) Failed to connect
```

### Findings

| Diagnostic Component | Result |
|---|---|
| DNS Resolution | Passed |
| Agent Installation | Passed |
| Agent Service | Active |
| DCR Association | Passed |
| Outbound HTTPS | Failed |
| Log Ingestion | Failed |

DNS successfully resolved the Azure Monitor endpoint.

However, the VM could not establish a TCP connection over port 443.

This indicated an outbound network connectivity issue.

---

## 11. Subnet Configuration Investigation

The following commands were executed from Cloud Shell:

```bash
NIC_ID=$(az vm show \
  -g rg-enterprise-lab-eastus \
  -n vm-linux-web01 \
  --query 'networkProfile.networkInterfaces[0].id' \
  -o tsv)

SUBNET_ID=$(az network nic show \
  --ids "$NIC_ID" \
  --query 'ipConfigurations[0].subnet.id' \
  -o tsv)

az network vnet subnet show \
  --ids "$SUBNET_ID" \
  --query '{
    Subnet:name,
    DefaultOutboundAccess:defaultOutboundAccess,
    NATGateway:natGateway.id,
    RouteTable:routeTable.id
  }' \
  -o json
```

### Observed Configuration

```json
{
  "DefaultOutboundAccess": false,
  "NATGateway": null,
  "RouteTable": null,
  "Subnet": "Web_Subnet"
}
```

### Root Cause Analysis

The subnet was configured as a private subnet with default outbound access disabled.

No NAT Gateway or custom route table was associated with the subnet.

The recorded configuration and HTTPS timeout strongly indicated that the VM lacked a working explicit outbound connectivity method.

Effective NSG rules were not captured, so an additional NSG restriction could not be independently ruled out.

---

## 12. Network Remediation

Azure NAT Gateway was selected as the recommended solution for providing explicit outbound connectivity.

### Recommended Configuration

| Resource | Configuration |
|---|---|
| NAT Gateway | nat-enterprise-eastus |
| Public IP | pip-enterprise-nat |
| SKU | Standard |
| Region | East US |
| Virtual Network | vnet-enterprise |
| Associated Subnet | Web_Subnet |
| IP Assignment | Static |
| Environment | Lab |

The recommended design provides outbound connectivity without assigning a public IP address directly to the virtual machine.

The existing private VM architecture and Azure Bastion access model are preserved.

Actual NAT resource names and association should be verified against the final Azure resource inventory.

---

## 13. Final Validation

The Log Analytics workspace was queried using:

```kusto
Heartbeat
| take 20
```

The query successfully returned multiple heartbeat records from the Linux virtual machine.

### Observed Results

| Property | Result |
|---|---|
| Computer | vm-linux-web01 |
| Category | Azure Monitor Agent |
| OS Type | Linux |
| Operating System | Ubuntu |
| OS Version | 24.04 |
| Agent Version | 1.46.0 |
| Communication Channel | Direct |
| Heartbeat Frequency | Approximately one minute |

Successful heartbeat ingestion confirmed that Azure Monitor Agent could communicate with the Log Analytics workspace following network remediation.

---

## 14. Final Validation Matrix

| Validation | Status |
|---|---|
| Azure Policy Compliance | PASS |
| Agent Deployment | PASS |
| Managed Identity Configuration | PASS |
| DCR Association | PASS |
| Agent Service | PASS |
| DNS Resolution | PASS |
| Outbound Telemetry Connectivity | PASS |
| Heartbeat Ingestion | PASS |
| Syslog Test Message | PASS |
| Email Notification Delivery | PASS — recipient confirmed |
| End-to-End Alert Firing | PENDING — correlate fired instance and notification |

---

## 15. Follow-Up Validation

Generate a simulated application failure on the Linux VM:

```bash
logger -p local0.err -t enterprise-lab \
"AZ-PRJ-001: Simulated application failure"
```

Query the Log Analytics workspace:

```kusto
Syslog
| where TimeGenerated > ago(30m)
| where SyslogMessage contains "AZ-PRJ-001"
| project TimeGenerated, Computer, Facility,
          SeverityLevel, SyslogMessage
| order by TimeGenerated desc
```

Two matching local0 error records appeared in the Syslog results on December 18, 2026, confirming ingestion. The alert rule and action group were configured and the recipient confirmed receipt of an email. Capture the matching fired alert instance to close end-to-end validation. See [monitoring implementation](../docs/05-monitoring.md).

---

## 16. Lessons Learned

- Azure Policy can affect the deployment of VM extensions.
- Resource governance should be maintained during troubleshooting.
- Azure Resource Manager REST API provides additional deployment capabilities.
- Successful extension provisioning does not guarantee successful log ingestion.
- DNS resolution and TCP connectivity must be tested separately.
- Azure Bastion provides administrative connectivity, not general outbound internet access.
- Private subnets require an appropriate connectivity method to reach public Azure Monitor endpoints.
- NAT Gateway enables outbound connections without directly exposing the VM to unsolicited inbound internet traffic.
- Azure Cloud Shell and the Linux VM terminal are separate execution environments.
- KQL can validate the operational status of monitored infrastructure.

---

## 17. Preventive Actions

- Verify required tags before deploying Azure resources.
- Document network connectivity requirements for monitoring agents.
- Verify Data Collection Rule associations during deployment.
- Test outbound HTTPS connectivity before relying on monitoring.
- Validate monitoring using both Heartbeat and Syslog queries.
- Configure cost alerts and remove temporary billable lab resources when no longer needed.
- Sanitize subscription identifiers, public IP addresses and credentials before publishing troubleshooting evidence.

---

## 18. Skills Demonstrated

- Azure Monitor
- Log Analytics
- Azure Monitor Agent
- Kusto Query Language (KQL)
- Azure Policy
- Azure Resource Manager REST API
- Azure CLI
- Managed Identities
- Azure Virtual Networking
- NAT Gateway
- Linux Administration
- Cloud Infrastructure Troubleshooting
- Incident Management
- Root Cause Analysis
- Cloud Governance

---

## 19. References

- [Azure Monitor Agent Installation](https://learn.microsoft.com/en-us/azure/azure-monitor/agents/azure-monitor-agent-manage)
- [Troubleshooting Azure Monitor Agent on Linux](https://learn.microsoft.com/en-us/azure/azure-monitor/agents/azure-monitor-agent-troubleshoot-linux-vm)
- [Azure Policy Tagging Policies](https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/tag-policies)
- [Azure Default Outbound Access](https://learn.microsoft.com/en-us/azure/virtual-network/ip-services/default-outbound-access)
- [Azure NAT Gateway](https://learn.microsoft.com/en-us/azure/nat-gateway/nat-overview)
- [Azure Monitor Agent Network Configuration](https://learn.microsoft.com/en-us/azure/azure-monitor/agents/azure-monitor-agent-network-configuration)

---

**Document Status:** Heartbeat and Syslog ingestion restored; email delivery confirmed. End-to-end alert firing evidence remains pending.

**Author:** Nelson Presendieu

**Project:** AZ-PRJ-001 — Enterprise Azure Infrastructure

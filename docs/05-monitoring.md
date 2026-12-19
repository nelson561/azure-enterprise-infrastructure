# Azure Monitoring and Alerting Implementation

## Objective

Implement centralized monitoring and automated incident notifications for a private Linux virtual machine.

## Architecture

```mermaid
flowchart TD
    VM[Linux Virtual Machine] --> AMA[Azure Monitor Agent]
    DCR[Data Collection Rule] -. Configuration .-> AMA
    AMA --> LAW[Log Analytics Workspace]
    LAW --> Alert[Azure Monitor Alert Rule]
    Alert --> AG[Action Group]
    AG --> Email[Email Notification]
```

## Monitoring Resources

| Resource | Name |
|---|---|
| Linux VM | vm-linux-web01 |
| Log Analytics workspace | law-enterprise-lab-eastus |
| Data Collection Rule | dcr-enterprise-linux-eastus |
| VM extension | AzureMonitorLinuxAgent |

The extension provisioning state was Succeeded (version 1.46), the agent service was active, and the DCR association was confirmed. Initially the private subnet had no working outbound connectivity; heartbeat ingestion was observed after remediation. See [INC-003](../troubleshooting/incident-003.md).

## Alert Rule Configuration

| Setting | Value |
|---|---|
| Alert Name | alert-linux-application-failure |
| Severity | 2 - Warning |
| Threshold | Greater than 0 |
| Aggregation | Count |
| Evaluation Frequency | 5 minutes |
| Action Group | ag-enterprise-it-ops |

## Alert Query

```kusto
Syslog
| where Computer =~ "vm-linux-web01"
| where SyslogMessage contains "Simulated application failure"
```

## Incident Simulation

```bash
logger -p local0.err -t enterprise-lab "AZ-PRJ-001: Simulated application failure"
```

## Validation Results

| Test | Result |
|---|---|
| Azure Monitor Agent | PASS |
| Heartbeat Ingestion | PASS |
| Syslog Collection | PASS |
| KQL Error Detection | PASS |
| Email Notification Delivery | PASS — recipient confirmed receipt |
| End-to-end alert rule firing | Pending — correlate fired alert instance with email |

The Syslog query returned two `local0` error messages from `vm-linux-web01` on December 18, 2026. Heartbeat records were observed approximately once per minute. Email receipt confirms delivery, but the corresponding fired alert instance still needs to be captured to establish end-to-end validation.

See [test results](../testing/test-results.md) and [final validation checklist](../testing/validation-checklist.md).

## Skills Demonstrated

- Azure Monitor
- Log Analytics
- Kusto Query Language
- Data Collection Rules
- Action Groups
- Alert Rules
- Incident Simulation
- Cloud Infrastructure Monitoring

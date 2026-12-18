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
| Email Notification Delivery | PASS |

## Skills Demonstrated

- Azure Monitor
- Log Analytics
- Kusto Query Language
- Data Collection Rules
- Action Groups
- Alert Rules
- Incident Simulation
- Cloud Infrastructure Monitoring

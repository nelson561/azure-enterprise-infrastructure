# Administration Scripts

- [azure-cli.sh](azure-cli.sh): read-only inventory for Bash/Azure Cloud Shell.
- [administration.ps1](administration.ps1): equivalent read-only inventory for PowerShell with Azure CLI.
- [deploy-bastion.sh](deploy-bastion.sh): existing Bastion deployment script; review resource scope, policy tags and cost before running.

Run inventory scripts only after authenticating and confirming the intended subscription:

```bash
bash scripts/azure-cli.sh rg-enterprise-lab-eastus
```

```powershell
./scripts/administration.ps1 -ResourceGroup rg-enterprise-lab-eastus
```

The inventory scripts were prepared for this documentation update and have not been executed against the live Azure subscription. Review their output for sensitive details before publishing.

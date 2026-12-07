# Project Enterprise � Operational Runbook

## 1. Purpose

This runbook documents routine operational procedures for the Project Enterprise HomeLab.

## 2. Hyper-V Management

Run Hyper-V management commands from an elevated PowerShell session on the Hyper-V host.

### View virtual machines

```powershell
Get-VM | Sort-Object Name | Format-Table Name, State, CPUUsage, MemoryAssigned, Uptime
```

### Start a virtual machine

```powershell
Start-VM -Name "DC01"
```

Replace DC01 with the intended VM name.

### Shut down a virtual machine

```powershell
Stop-VM -Name "DC01"
```

Use a graceful guest shutdown whenever possible. Avoid forcing a VM off unless necessary.

### View virtual switch configuration

```powershell
Get-VMSwitch | Format-Table Name, SwitchType
```

## 3. Backup Operations

### Run a full VM export

```powershell
.\automation\powershell\Export-HyperVVMs.ps1
```

The script exports VMs to local staging and copies the results to the NAS.

Backup destination:

`\\NAS-HOST\Backups\HyperV-Exports`

### Review backup results

Each backup folder should contain:
- One folder per exported VM
- `export-summary.csv`
- Export transcript log

Confirm that all expected VMs report Success in the summary.

### Preview backup retention

```powershell
.\automation\powershell\Invoke-HyperVBackupRetention.ps1
```

Review the retention plan before considering cleanup.

### Apply backup retention

```powershell
.\automation\powershell\Invoke-HyperVBackupRetention.ps1 -Apply
```

Only run this after reviewing the preview output.

## 4. Recovery Operations

VM exports can be imported through Hyper-V Manager or PowerShell.

Before restoring:
1. Identify the required backup folder.
2. Review its export summary.
3. Select an appropriate isolated virtual switch for testing.
4. Import and validate the VM before reconnecting it to LabNet.

Domain controllers require additional care during recovery. Do not reconnect a test copy of a domain controller to the live domain network.

## 5. Git Repository Operations

### Review working tree

```powershell
git status
```

### Review recent commits

```powershell
git log --oneline -10
```

### Stage and commit changes

```powershell
git add .
git commit -m "Describe the change"
```

Review staged files before committing. Never commit credentials, private keys, recovery passwords, or other secrets.

## 6. Operational Notes

- Verify backup results after each export.
- Retention runs in preview mode unless `-Apply` is specified.
- Periodically perform an isolated restore test.
- Keep infrastructure documentation updated when configuration changes.
- Treat Windows Server Preview builds as experimental.

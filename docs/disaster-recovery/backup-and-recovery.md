# Backup and Recovery

## Backup Target

- NAS: Buffalo LinkStation LS710D
- Destination: `\\NAS-HOST\Backups\HyperV-Exports`
- Backup method: Hyper-V VM export to local staging, followed by Robocopy to NAS
- Scope: All five Hyper-V virtual machines

## Initial Backup

- Date: December 7, 2026
- Result: Successful
- Virtual machines exported: 5 of 5
- Backup size: 142.72 GB
- Backup directory: `2026-12-07_060646`

## Backup Components

Each VM export contains its virtual machine configuration and virtual disk data.

The export process stages data locally before copying it to the NAS. A CSV summary and transcript log are retained with each backup.

## Retention Policy

The retention script is:

`automation/powershell/Invoke-HyperVBackupRetention.ps1`

Current policy:
- Retain the three most recent successful full backups.
- Retain the latest successful backup from each of the preceding six months.
- Protect incomplete or failed backups from automatic deletion.
- Preview the retention plan before applying deletions.

Run a preview:

`.\automation\powershell\Invoke-HyperVBackupRetention.ps1`

Apply the reviewed plan:

`.\automation\powershell\Invoke-HyperVBackupRetention.ps1 -Apply`

## Recovery Considerations

- Restore VM exports using Hyper-V Manager or PowerShell.
- Restore domain controllers carefully; avoid introducing duplicate or conflicting domain controller instances.
- Validate restored VMs in an isolated network before reconnecting them to the lab network.
- Perform periodic restore tests to verify backup usability.

## Limitations

- The NAS is a single-bay device and does not provide independent storage redundancy.
- Successful exports do not replace periodic restore testing.
- Running VM exports should not be assumed to provide application-consistent backups for every workload.
- A second independent backup copy is a future improvement.

# Project Enterprise - Hyper-V Backup Retention

param(
    [switch]$Apply
)

$ErrorActionPreference = "Stop"

$BackupRoot = "\\NAS-HOST\Backups\HyperV-Exports"
$KeepRecent = 3
$MonthlyLookback = 6

$ExpectedVMs = @("DC01", "DC02", "LNX01", "WS01", "WS02")

if (-not (Test-Path $BackupRoot)) {
    throw "Backup destination unavailable: $BackupRoot"
}

$Backups = Get-ChildItem $BackupRoot -Directory |
    Where-Object { $_.Name -match '^\d{4}-\d{2}-\d{2}_\d{6}$' } |
    Sort-Object Name -Descending

$ValidBackups = @()

foreach ($Backup in $Backups) {
    $Summary = Join-Path $Backup.FullName "export-summary.csv"

    if (-not (Test-Path $Summary)) {
        continue
    }

    try {
        $Results = @(Import-Csv $Summary)

        $Names = @($Results | ForEach-Object { $_.VM })
        $AllSuccessful = @(
            $Results | Where-Object { $_.Result -ne "Success" }
        ).Count -eq 0

        $AllExportsPresent = $true

        foreach ($VMName in $ExpectedVMs) {
            $VMFolder = Join-Path $Backup.FullName $VMName

            if ($VMName -notin $Names -or
                -not (Test-Path $VMFolder) -or
                -not (Get-ChildItem $VMFolder -Recurse -File -ErrorAction SilentlyContinue | Select-Object -First 1)) {
                $AllExportsPresent = $false
                break
            }
        }

        if ($Results.Count -eq $ExpectedVMs.Count -and
            $AllSuccessful -and
            $AllExportsPresent) {

            $BackupDate = [datetime]::ParseExact(
                $Backup.Name,
                "yyyy-MM-dd_HHmmss",
                $null
            )

            $ValidBackups += [PSCustomObject]@{
                Folder = $Backup
                Date = $BackupDate
            }
        }
    }
    catch {
        Write-Warning "Could not validate $($Backup.Name): $($_.Exception.Message)"
    }
}

if ($ValidBackups.Count -eq 0) {
    throw "No valid backups found. No cleanup will be performed."
}

$Keep = @{}

# Keep the three most recent successful backups.
$ValidBackups |
    Sort-Object Date -Descending |
    Select-Object -First $KeepRecent |
    ForEach-Object {
        $Keep[$_.Folder.FullName] = "Recent backup"
    }

# Keep the latest successful backup in each month
# within the six-month lookback period.
$Cutoff = (Get-Date).AddMonths(-$MonthlyLookback)

$ValidBackups |
    Where-Object { $_.Date -ge $Cutoff -and $_.Date -le (Get-Date) } |
    Group-Object { $_.Date.ToString("yyyy-MM") } |
    ForEach-Object {
        $Latest = $_.Group | Sort-Object Date -Descending |
            Select-Object -First 1

        $Keep[$Latest.Folder.FullName] = "Monthly archive"
    }

Write-Host "`nBACKUP RETENTION PLAN" -ForegroundColor Cyan

foreach ($Backup in $Backups) {
    if ($Keep.ContainsKey($Backup.FullName)) {
        Write-Host "KEEP:   $($Backup.Name) - $($Keep[$Backup.FullName])" -ForegroundColor Green
    }
    elseif ($Backup.FullName -in @($ValidBackups | ForEach-Object { $_.Folder.FullName })) {
        if ($Apply) {
            Remove-Item $Backup.FullName -Recurse -Force
            Write-Host "DELETED: $($Backup.Name)" -ForegroundColor Yellow
        }
        else {
            Write-Host "WOULD DELETE: $($Backup.Name)" -ForegroundColor Yellow
        }
    }
    else {
        Write-Host "PROTECTED: $($Backup.Name) - incomplete or invalid backup" -ForegroundColor Cyan
    }
}

if (-not $Apply) {
    Write-Host "`nPreview only. Run with -Apply to execute cleanup."
}

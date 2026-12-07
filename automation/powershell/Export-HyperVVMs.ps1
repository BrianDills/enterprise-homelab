# Project Enterprise - Hyper-V VM Export
# Local staging, then copy to Buffalo NAS

$ErrorActionPreference = "Stop"

$Destination = "\\NAS-HOST\Backups\HyperV-Exports"
$Timestamp = Get-Date -Format "yyyy-MM-dd_HHmmss"
$BackupFolder = Join-Path $Destination $Timestamp
$StageRoot = Join-Path $env:TEMP "ProjectEnterprise-VMExport-$Timestamp"
$LogFile = Join-Path $env:TEMP "ProjectEnterprise-Export-$Timestamp.log"

if (-not (Test-Path "\\NAS-HOST\Backups")) {
    throw "NAS destination unavailable."
}

New-Item -Path $BackupFolder -ItemType Directory -Force | Out-Null
New-Item -Path $StageRoot -ItemType Directory -Force | Out-Null

$Results = @()
$TranscriptStarted = $false

try {
    Start-Transcript -Path $LogFile -ErrorAction Stop | Out-Null
    $TranscriptStarted = $true

    $VMs = @(Get-VM | Sort-Object Name)

    foreach ($VM in $VMs) {
        Write-Host "`nExporting $($VM.Name) locally..." -ForegroundColor Cyan

        $Source = Join-Path $StageRoot $VM.Name
        $Target = Join-Path $BackupFolder $VM.Name

        try {
            Export-VM -VM $VM -Path $StageRoot -ErrorAction Stop

            if (-not (Test-Path $Source)) {
                throw "Expected export directory was not created: $Source"
            }

            Write-Host "Copying $($VM.Name) to NAS..." -ForegroundColor Cyan

            & robocopy $Source $Target /E /COPY:DAT /DCOPY:DAT /R:2 /W:5 /MT:4

            $RobocopyExitCode = $LASTEXITCODE

            if ($RobocopyExitCode -ge 8) {
                throw "Robocopy failed with exit code $RobocopyExitCode"
            }

            $SourceFiles = @(Get-ChildItem $Source -Recurse -File)
            $TargetFiles = @(Get-ChildItem $Target -Recurse -File)

            if ($SourceFiles.Count -eq 0 -or
                $SourceFiles.Count -ne $TargetFiles.Count) {
                throw "NAS copy verification failed for $($VM.Name)."
            }

            Remove-Item $Source -Recurse -Force

            $Results += [PSCustomObject]@{
                VM = $VM.Name
                Result = "Success"
                Error = ""
            }

            Write-Host "SUCCESS: $($VM.Name)" -ForegroundColor Green
        }
        catch {
            $Results += [PSCustomObject]@{
                VM = $VM.Name
                Result = "Failed"
                Error = $_.Exception.Message
            }

            Write-Host "FAILED: $($VM.Name) - $_" -ForegroundColor Red
        }
    }
}
catch {
    Write-Host "BACKUP PROCESS ERROR: $_" -ForegroundColor Red
}
finally {
    if ($TranscriptStarted) {
        Stop-Transcript | Out-Null
    }

    $Results | Export-Csv `
        (Join-Path $BackupFolder "export-summary.csv") `
        -NoTypeInformation

    if (Test-Path $LogFile) {
        Copy-Item $LogFile $BackupFolder -ErrorAction Continue
    }

    Write-Host "`nBACKUP SUMMARY" -ForegroundColor Cyan
    $Results | Format-Table -AutoSize

    if (Test-Path $StageRoot) {
        $Remaining = Get-ChildItem $StageRoot -Force

        if ($Remaining.Count -eq 0) {
            Remove-Item $StageRoot -Force
        }
        else {
            Write-Warning "Staging data preserved for troubleshooting: $StageRoot"
        }
    }
}

if ($Results.Count -eq 0 -or
    @($Results | Where-Object Result -ne "Success").Count -gt 0) {
    exit 1
}

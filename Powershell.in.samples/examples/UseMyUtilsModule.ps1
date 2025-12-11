<#
.SYNOPSIS
    Example of using the MyUtils module

.DESCRIPTION
    Demonstrates how to use the custom MyUtils module
#>

# Import module
$ModulePath = Join-Path $PSScriptRoot "..\modules\MyUtils"
Import-Module $ModulePath -Force

Write-Host "=== MyUtils Module Examples ===" -ForegroundColor Cyan

# Example 1: Calculate directory size
Write-Host "`n--- Directory Size ---" -ForegroundColor Yellow
$WindowsSize = Get-DirectorySize -Path "$env:SystemRoot\System32"
Write-Host "System32 Ordner:"
Write-Host "  Dateien: $($WindowsSize.DateiAnzahl)"
Write-Host "  Size: $($WindowsSize.SizeMB) MB"

# Example 2: System Snapshot
Write-Host "`n--- System Snapshot ---" -ForegroundColor Yellow
$Snapshot = Get-SystemSnapshot
Write-Host "CPU Usage: $([math]::Round($Snapshot.CPU_Usage, 2))%"
Write-Host "Total RAM: $($Snapshot.RAM_TotalGB) GB"
Write-Host "Free RAM: $($Snapshot.RAM_FreeGB) GB"
Write-Host "Processes: $($Snapshot.ProcessCount)"
Write-Host "Running Services: $($Snapshot.ServicesRunning)"

# Example 3: Logging
Write-Host "`n--- Logging Example ---" -ForegroundColor Yellow
Write-Log -Message "Application started" -Level Info
Write-Log -Message "This is a warning" -Level Warning
Write-Log -Message "Example of an error" -Level Error

# Optional: Log to file
$LogFile = Join-Path $env:TEMP "MyUtils-Demo.log"
Write-Log -Message "Log entry to file" -Level Info -LogFile $LogFile
Write-Host "Log file created: $LogFile"

# Example 4: Check temp files (Dry Run)
Write-Host "`n--- Temporary Files (Dry Run) ---" -ForegroundColor Yellow
Clear-TempFiles -DryRun

Write-Host "`n=== Examples completed ===" -ForegroundColor Cyan
Write-Host "Module can be removed with: Remove-Module MyUtils"

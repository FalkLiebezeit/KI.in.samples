<#
.SYNOPSIS
    Collect System Information

.DESCRIPTION
    Collects comprehensive system information for reports and monitoring
#>

Write-Host "=== SYSTEM INFORMATION REPORT ===" -ForegroundColor Cyan
Write-Host "Created on: $(Get-Date -Format 'dd.MM.yyyy HH:mm:ss')"
Write-Host ""

# Computer information
Write-Host "--- Computer Information ---" -ForegroundColor Yellow
$ComputerInfo = Get-ComputerInfo -Property CsName, CsManufacturer, CsModel, OsName, OsVersion, OsArchitecture
Write-Host "Name: $($ComputerInfo.CsName)"
Write-Host "Manufacturer: $($ComputerInfo.CsManufacturer)"
Write-Host "Model: $($ComputerInfo.CsModel)"
Write-Host "Operating System: $($ComputerInfo.OsName)"
Write-Host "Version: $($ComputerInfo.OsVersion)"
Write-Host "Architecture: $($ComputerInfo.OsArchitecture)"

# CPU information
Write-Host "`n--- Processor ---" -ForegroundColor Yellow
$CPU = Get-WmiObject Win32_Processor
Write-Host "Name: $($CPU.Name)"
Write-Host "Cores: $($CPU.NumberOfCores)"
Write-Host "Logical Processors: $($CPU.NumberOfLogicalProcessors)"
Write-Host "Max Clock Speed: $($CPU.MaxClockSpeed) MHz"

# Memory information
Write-Host "`n--- Memory ---" -ForegroundColor Yellow
$RAM = Get-WmiObject Win32_ComputerSystem
$TotalRAM = [math]::Round($RAM.TotalPhysicalMemory / 1GB, 2)
$FreeRAM = [math]::Round((Get-WmiObject Win32_OperatingSystem).FreePhysicalMemory / 1MB, 2)
$UsedRAM = [math]::Round($TotalRAM - ($FreeRAM / 1024), 2)

Write-Host "Total: $TotalRAM GB"
Write-Host "Used: $UsedRAM GB"
Write-Host "Free: $([math]::Round($FreeRAM / 1024, 2)) GB"
Write-Host "Usage: $([math]::Round(($UsedRAM / $TotalRAM) * 100, 1))%"

# Disk information
Write-Host "`n--- Disks ---" -ForegroundColor Yellow
$Disks = Get-WmiObject Win32_LogicalDisk -Filter "DriveType=3"
foreach ($Disk in $Disks) {
    $Gesamt = [math]::Round($Disk.Size / 1GB, 2)
    $Frei = [math]::Round($Disk.FreeSpace / 1GB, 2)
    $Verwendet = $Gesamt - $Frei
    $Prozent = [math]::Round(($Verwendet / $Gesamt) * 100, 1)
    
    Write-Host "`nDrive $($Disk.DeviceID)"
    Write-Host "  Total: $Gesamt GB"
    Write-Host "  Used: $Verwendet GB"
    Write-Host "  Free: $Frei GB"
    Write-Host "  Usage: $Prozent%"
}

# Network adapters
Write-Host "`n--- Network Adapters ---" -ForegroundColor Yellow
$NetAdapters = Get-NetAdapter | Where-Object Status -eq 'Up'
foreach ($Adapter in $NetAdapters) {
    Write-Host "`n$($Adapter.Name)"
    Write-Host "  Status: $($Adapter.Status)"
    Write-Host "  Speed: $($Adapter.LinkSpeed)"
    
    $IPConfig = Get-NetIPAddress -InterfaceIndex $Adapter.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue
    if ($IPConfig) {
        Write-Host "  IPv4: $($IPConfig.IPAddress)"
    }
}

# Process overview
Write-Host "`n--- Top 10 Processes (by Memory) ---" -ForegroundColor Yellow
Get-Process | 
    Sort-Object WorkingSet -Descending | 
    Select-Object -First 10 |
    ForEach-Object {
        $MemMB = [math]::Round($_.WorkingSet / 1MB, 2)
        Write-Host "  $($_.Name): $MemMB MB"
    }

# Services status
Write-Host "`n--- Services Overview ---" -ForegroundColor Yellow
$Services = Get-Service
$Running = ($Services | Where-Object Status -eq 'Running').Count
$Stopped = ($Services | Where-Object Status -eq 'Stopped').Count
Write-Host "Running: $Running"
Write-Host "Stopped: $Stopped"
Write-Host "Total: $($Services.Count)"

# System uptime
Write-Host "`n--- System Uptime ---" -ForegroundColor Yellow
$OS = Get-WmiObject Win32_OperatingSystem
$Uptime = (Get-Date) - $OS.ConvertToDateTime($OS.LastBootUpTime)
Write-Host "Last Boot: $($OS.ConvertToDateTime($OS.LastBootUpTime))"
Write-Host "Uptime: $([math]::Floor($Uptime.TotalDays)) days, $($Uptime.Hours) hours, $($Uptime.Minutes) minutes"

Write-Host "`n=== END OF REPORT ===" -ForegroundColor Cyan

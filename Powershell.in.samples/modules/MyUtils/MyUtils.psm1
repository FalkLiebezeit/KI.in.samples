<#
.SYNOPSIS
    MyUtils - Custom PowerShell Module

.DESCRIPTION
    Collection of useful utility functions
#>

# Function: Calculate directory size
function Get-DirectorySize {
    <#
    .SYNOPSIS
        Calculates the total size of a directory
    
    .PARAMETER Path
        Path to the directory
    
    .EXAMPLE
        Get-DirectorySize -Path "C:\Windows"
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$Path
    )
    
    if (-not (Test-Path $Path)) {
        Write-Error "Path not found: $Path"
        return
    }
    
    $Items = Get-ChildItem -Path $Path -Recurse -File -ErrorAction SilentlyContinue
    $TotalSize = ($Items | Measure-Object -Property Length -Sum).Sum
    
    [PSCustomObject]@{
        Path = $Path
        FileCount = $Items.Count
        SizeBytes = $TotalSize
        SizeMB = [math]::Round($TotalSize / 1MB, 2)
        SizeGB = [math]::Round($TotalSize / 1GB, 2)
    }
}

# Function: Clean up temporary files
function Clear-TempFiles {
    <#
    .SYNOPSIS
        Cleans up temporary files
    
    .PARAMETER DryRun
        If set, only displays files without deleting them
    
    .EXAMPLE
        Clear-TempFiles -DryRun
    #>
    [CmdletBinding()]
    param(
        [switch]$DryRun
    )
    
    $TempPaths = @(
        $env:TEMP
        "$env:USERPROFILE\AppData\Local\Temp"
    )
    
    $TotalSize = 0
    $FileCount = 0
    
    foreach ($TempPath in $TempPaths) {
        if (Test-Path $TempPath) {
            $Files = Get-ChildItem -Path $TempPath -File -Recurse -ErrorAction SilentlyContinue
            $Size = ($Files | Measure-Object -Property Length -Sum).Sum
            $TotalSize += $Size
            $FileCount += $Files.Count
            
            if (-not $DryRun) {
                $Files | Remove-Item -Force -ErrorAction SilentlyContinue
                Write-Host "Cleaned: $TempPath"
            }
        }
    }
    
    $SizeMB = [math]::Round($TotalSize / 1MB, 2)
    
    if ($DryRun) {
        Write-Host "DRY RUN: Would delete $FileCount files ($SizeMB MB)"
    }
    else {
        Write-Host "Deleted: $FileCount files ($SizeMB MB)"
    }
}

# Function: Create system snapshot
function Get-SystemSnapshot {
    <#
    .SYNOPSIS
        Creates a snapshot of key system metrics
    
    .EXAMPLE
        Get-SystemSnapshot
    #>
    [CmdletBinding()]
    param()
    
    $OS = Get-WmiObject Win32_OperatingSystem
    $CPU = Get-WmiObject Win32_Processor
    $RAM = Get-WmiObject Win32_ComputerSystem
    
    [PSCustomObject]@{
        Timestamp = Get-Date
        ComputerName = $env:COMPUTERNAME
        CPU_Usage = (Get-Counter '\Processor(_Total)\% Processor Time').CounterSamples.CookedValue
        RAM_TotalGB = [math]::Round($RAM.TotalPhysicalMemory / 1GB, 2)
        RAM_FreeGB = [math]::Round($OS.FreePhysicalMemory / 1MB / 1024, 2)
        ProcessCount = (Get-Process).Count
        ServicesRunning = (Get-Service | Where-Object Status -eq 'Running').Count
    }
}

# Function: Write log entry
function Write-Log {
    <#
    .SYNOPSIS
        Writes formatted log entry
    
    .PARAMETER Message
        Log message
    
    .PARAMETER Level
        Log level (Info, Warning, Error)
    
    .PARAMETER LogFile
        Path to log file (optional)
    
    .EXAMPLE
        Write-Log -Message "Operation started" -Level Info
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$Message,
        
        [ValidateSet("Info", "Warning", "Error")]
        [string]$Level = "Info",
        
        [string]$LogFile
    )
    
    $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $LogEntry = "[$Timestamp] [$Level] $Message"
    
    # Console output with color
    $Color = switch ($Level) {
        "Info"    { "White" }
        "Warning" { "Yellow" }
        "Error"   { "Red" }
    }
    
    Write-Host $LogEntry -ForegroundColor $Color
    
    # Write to file (optional)
    if ($LogFile) {
        Add-Content -Path $LogFile -Value $LogEntry
    }
}

# Export functions
Export-ModuleMember -Function Get-DirectorySize, Clear-TempFiles, Get-SystemSnapshot, Write-Log

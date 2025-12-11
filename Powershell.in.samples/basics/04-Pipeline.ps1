<#
.SYNOPSIS
    Demonstrates the PowerShell pipeline

.DESCRIPTION
    Examples for pipeline operations and cmdlet chaining
#>

# Basic pipeline
Write-Host "=== Processes with high CPU usage ==="
Get-Process | 
    Where-Object { $_.CPU -gt 10 } | 
    Select-Object -First 5 Name, CPU, WorkingSet |
    Format-Table -AutoSize

# Pipeline with Sort-Object
Write-Host "`n=== Top 10 processes by memory ==="
Get-Process | 
    Sort-Object WorkingSet -Descending | 
    Select-Object -First 10 Name, @{Name="Memory(MB)";Expression={[math]::Round($_.WorkingSet/1MB,2)}} |
    Format-Table -AutoSize

# Pipeline with Group-Object
Write-Host "`n=== Files grouped by extension ==="
Get-ChildItem -Path $env:USERPROFILE\Documents -File -ErrorAction SilentlyContinue | 
    Group-Object Extension | 
    Select-Object Name, Count |
    Sort-Object Count -Descending |
    Format-Table -AutoSize

# Pipeline with ForEach-Object
Write-Host "`n=== Transform numbers ==="
1..10 | ForEach-Object {
    [PSCustomObject]@{
        Number = $_
        Square = $_ * $_
        IsEven = ($_ % 2) -eq 0
    }
} | Format-Table -AutoSize

# Pipeline with Measure-Object
Write-Host "`n=== Statistics for number series ==="
$Numbers = 1..100
$Stats = $Numbers | Measure-Object -Average -Sum -Maximum -Minimum

Write-Host "Count: $($Stats.Count)"
Write-Host "Sum: $($Stats.Sum)"
Write-Host "Average: $($Stats.Average)"
Write-Host "Minimum: $($Stats.Minimum)"
Write-Host "Maximum: $($Stats.Maximum)"

# Pipeline with Where-Object and complex filters
Write-Host "`n=== Filtered services ==="
Get-Service | 
    Where-Object { $_.Status -eq 'Running' -and $_.StartType -eq 'Automatic' } |
    Select-Object -First 10 Name, DisplayName, Status |
    Format-Table -AutoSize

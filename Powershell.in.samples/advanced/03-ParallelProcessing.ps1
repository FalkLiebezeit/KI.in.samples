<#
.SYNOPSIS
    Demonstrates parallel processing in PowerShell

.DESCRIPTION
    ForEach-Object -Parallel (PowerShell 7+), Jobs and Runspaces
#>

# Check if PowerShell 7+ is being used
$PS7Plus = $PSVersionTable.PSVersion.Major -ge 7

if ($PS7Plus) {
    Write-Host "=== ForEach-Object -Parallel (PowerShell 7+) ==="
    
    # Sequential processing
    Write-Host "`nSequential processing:"
    $StopwatchSeq = [System.Diagnostics.Stopwatch]::StartNew()
    1..5 | ForEach-Object {
        Start-Sleep -Seconds 1
        Write-Host "  Processing $_"
    }
    $StopwatchSeq.Stop()
    Write-Host "Time: $($StopwatchSeq.Elapsed.TotalSeconds) seconds"
    
    # Parallel processing
    Write-Host "`nParallel processing:"
    $StopwatchPar = [System.Diagnostics.Stopwatch]::StartNew()
    1..5 | ForEach-Object -Parallel {
        Start-Sleep -Seconds 1
        Write-Host "  Processing $_"
    } -ThrottleLimit 5
    $StopwatchPar.Stop()
    Write-Host "Time: $($StopwatchPar.Elapsed.TotalSeconds) seconds"
    
    # Practical example: Fetch multiple URLs in parallel
    Write-Host "`n=== Fetch URLs in Parallel ==="
    $urls = @(
        "https://www.google.com"
        "https://www.microsoft.com"
        "https://www.github.com"
    )
    
    $results = $urls | ForEach-Object -Parallel {
        try {
            $response = Invoke-WebRequest -Uri $_ -UseBasicParsing -TimeoutSec 5
            [PSCustomObject]@{
                URL = $_
                StatusCode = $response.StatusCode
                Erfolg = $true
            }
        }
        catch {
            [PSCustomObject]@{
                URL = $_
                StatusCode = $null
                Erfolg = $false
            }
        }
    } -ThrottleLimit 3
    
    $results | Format-Table -AutoSize
}
else {
    Write-Host "=== PowerShell Jobs (PowerShell 5.1) ===" -ForegroundColor Yellow
    Write-Host "Note: For -Parallel you need PowerShell 7+"
}

# Background Jobs (works in all versions)
Write-Host "`n=== Background Jobs ==="

# Start job
$job1 = Start-Job -ScriptBlock {
    Start-Sleep -Seconds 2
    Get-Process | Select-Object -First 10 Name, CPU
}

$job2 = Start-Job -ScriptBlock {
    Start-Sleep -Seconds 2
    Get-Service | Where-Object Status -eq 'Running' | Select-Object -First 10 Name
}

Write-Host "Jobs started, waiting for results..."

# Wait for jobs
Wait-Job -Job $job1, $job2 | Out-Null

# Retrieve results
Write-Host "`nJob 1 - Processes:"
Receive-Job -Job $job1 | Format-Table -AutoSize

Write-Host "Job 2 - Services:"
Receive-Job -Job $job2 | Format-Table -AutoSize

# Clean up jobs
Remove-Job -Job $job1, $job2

Write-Host "`nJobs completed and cleaned up"

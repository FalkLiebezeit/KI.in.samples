<#
.SYNOPSIS
    Demonstrates error handling in PowerShell

.DESCRIPTION
    Try/Catch/Finally, ErrorAction and error handling
#>

# Try-Catch-Finally
Write-Host "=== Try-Catch-Finally ==="
try {
    # Attempt to divide by zero
    $Ergebnis = 10 / 0
    Write-Host "Result: $Ergebnis"
}
catch [System.DivideByZeroException] {
    Write-Host "Error: Division by zero is not allowed!" -ForegroundColor Red
}
catch {
    Write-Host "An unexpected error occurred: $_" -ForegroundColor Red
}
finally {
    Write-Host "Cleanup: This block is always executed"
}

# Try-Catch with specific errors
Write-Host "`n=== File Access with Error Handling ==="
try {
    $Inhalt = Get-Content -Path "C:\NonExistentFile.txt" -ErrorAction Stop
}
catch [System.IO.FileNotFoundException] {
    Write-Host "File was not found" -ForegroundColor Yellow
}
catch {
    Write-Host "Error reading file: $($_.Exception.Message)" -ForegroundColor Red
}

# ErrorAction Parameter
Write-Host "`n=== ErrorAction Examples ==="

# SilentlyContinue - Suppress errors
$Dienst = Get-Service -Name "NonExistentService" -ErrorAction SilentlyContinue
if ($null -eq $Dienst) {
    Write-Host "Service not found (error was suppressed)"
}

# Throw custom errors
function Test-Number {
    param([int]$Zahl)
    
    if ($Zahl -lt 0) {
        throw "Negative numbers are not allowed!"
    }
    return $Zahl * 2
}

try {
    $Ergebnis = Test-Number -Zahl -5
}
catch {
    Write-Host "Error in Test-Number: $_" -ForegroundColor Red
}

# $Error Variable
Write-Host "`n=== Error Log ==="
Write-Host "Number of errors in this session: $($Error.Count)"
if ($Error.Count -gt 0) {
    Write-Host "Last error: $($Error[0].Exception.Message)"
}

# ErrorActionPreference
Write-Host "`n=== ErrorActionPreference ==="
$OriginalPreference = $ErrorActionPreference
$ErrorActionPreference = "Stop"

try {
    # This operation would normally only issue a warning
    Get-Item "C:\NonExistent" 
}
catch {
    Write-Host "Error caught by ErrorActionPreference Stop" -ForegroundColor Yellow
}
finally {
    $ErrorActionPreference = $OriginalPreference
}

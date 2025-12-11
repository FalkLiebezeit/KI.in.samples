<#
.SYNOPSIS
    Demonstrates the use of variables in PowerShell

.DESCRIPTION
    This script shows various variable types and their usage
#>

# String variables
$Name = "PowerShell"
$Greeting = "Hello, $Name!"
Write-Host $Greeting

# Numeric variables
$Number1 = 42
$Number2 = 8
$Sum = $Number1 + $Number2
Write-Host "Sum: $Sum"

# Boolean variables
$IsActive = $true
$IsLocked = $false

if ($IsActive) {
    Write-Host "Status: Active"
}

# Arrays
$Colors = @("Red", "Green", "Blue")
Write-Host "First color: $($Colors[0])"
Write-Host "All colors: $($Colors -join ', ')"

# HashTables (Dictionaries)
$Person = @{
    Name = "John Doe"
    Age = 30
    City = "New York"
}

Write-Host "Name: $($Person.Name)"
Write-Host "Age: $($Person.Age)"

# Environment variables
Write-Host "Computer name: $env:COMPUTERNAME"
Write-Host "Username: $env:USERNAME"

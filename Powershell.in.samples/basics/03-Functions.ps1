<#
.SYNOPSIS
    Demonstrates functions in PowerShell

.DESCRIPTION
    Various types of functions and parameters
#>

# Simple function
function Write-Greeting {
    Write-Host "Hello from a function!"
}

# Function with parameters
function Get-Sum {
    param(
        [int]$A,
        [int]$B
    )
    return $A + $B
}

# Function with advanced parameters
function Get-PersonInfo {
    param(
        [Parameter(Mandatory=$true)]
        [string]$Name,
        
        [Parameter(Mandatory=$false)]
        [int]$Age = 0,
        
        [ValidateSet("Berlin", "Munich", "Hamburg")]
        [string]$City = "Berlin"
    )
    
    Write-Host "Name: $Name"
    Write-Host "Age: $Age"
    Write-Host "City: $City"
}

# Function with pipeline support
function Get-Square {
    param(
        [Parameter(ValueFromPipeline=$true)]
        [int]$Number
    )
    
    process {
        return $Number * $Number
    }
}

# Example calls
Write-Host "=== Simple Function ==="
Write-Greeting

Write-Host "`n=== Function with Parameters ==="
$Sum = Get-Sum -A 10 -B 32
Write-Host "Sum: $Sum"

Write-Host "`n=== Advanced Parameters ==="
Get-PersonInfo -Name "Anna Schmidt" -Age 28 -City "Hamburg"

Write-Host "`n=== Pipeline Function ==="
1..5 | Get-Square | ForEach-Object { Write-Host "Square: $_" }

# Advanced Function (Cmdlet-Style)
function Get-FileSize {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$Path
    )
    
    if (Test-Path $Path) {
        $Item = Get-Item $Path
        $Size = $Item.Length / 1KB
        Write-Host "File size: $([math]::Round($Size, 2)) KB"
    }
    else {
        Write-Warning "File not found: $Path"
    }
}

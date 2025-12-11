<#
.SYNOPSIS
    Demonstrates object-oriented programming in PowerShell

.DESCRIPTION
    Classes, inheritance and objects in PowerShell 5+
#>

# Define simple class
class Person {
    [string]$Vorname
    [string]$Nachname
    [int]$Alter
    
    # Constructor
    Person([string]$vorname, [string]$nachname, [int]$alter) {
        $this.Vorname = $vorname
        $this.Nachname = $nachname
        $this.Alter = $alter
    }
    
    # Method
    [string]GetVollstaendigerName() {
        return "$($this.Vorname) $($this.Nachname)"
    }
    
    [void]GeburtstagFeiern() {
        $this.Alter++
        Write-Host "$($this.GetVollstaendigerName()) is now $($this.Alter) years old"
    }
}

# Class with inheritance
class Mitarbeiter : Person {
    [string]$Position
    [decimal]$Gehalt
    
    Mitarbeiter([string]$vorname, [string]$nachname, [int]$alter, [string]$position, [decimal]$gehalt) 
        : base($vorname, $nachname, $alter) {
        $this.Position = $position
        $this.Gehalt = $gehalt
    }
    
    [void]ErhoehungGeben([decimal]$prozent) {
        $this.Gehalt = $this.Gehalt * (1 + $prozent / 100)
        Write-Host "$($this.GetVollstaendigerName()) receives a salary increase to $($this.Gehalt)€"
    }
    
    [string]GetInfo() {
        return "$($this.GetVollstaendigerName()) - $($this.Position)"
    }
}

# Using examples
Write-Host "=== Person Object ==="
$person1 = [Person]::new("Max", "Mustermann", 30)
Write-Host "Name: $($person1.GetVollstaendigerName())"
Write-Host "Age: $($person1.Alter)"
$person1.GeburtstagFeiern()

Write-Host "`n=== Employee Object ==="
$mitarbeiter1 = [Mitarbeiter]::new("Anna", "Schmidt", 28, "Entwicklerin", 55000)
Write-Host $mitarbeiter1.GetInfo()
$mitarbeiter1.ErhoehungGeben(10)

# PSCustomObject (Alternative for simple objects)
Write-Host "`n=== PSCustomObject ==="
$kunde = [PSCustomObject]@{
    KundenID = 1001
    Name = "Company ABC"
    Ort = "Berlin"
    Umsatz = 150000
}

Write-Host "Customer: $($kunde.Name) from $($kunde.Ort)"

# Array of objects
Write-Host "`n=== Array of Employees ==="
$team = @(
    [Mitarbeiter]::new("Lisa", "Müller", 32, "Team Lead", 65000)
    [Mitarbeiter]::new("Tom", "Weber", 25, "Junior Dev", 45000)
    [Mitarbeiter]::new("Sarah", "Koch", 29, "Senior Dev", 60000)
)

$team | ForEach-Object {
    Write-Host "  - $($_.GetInfo())"
}

# Calculate total salary
$GesamtGehalt = ($team | Measure-Object -Property Gehalt -Sum).Sum
Write-Host "`nTotal salary: $GesamtGehalt€"

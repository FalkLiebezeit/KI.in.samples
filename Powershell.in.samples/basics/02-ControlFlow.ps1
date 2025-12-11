<#
.SYNOPSIS
    Demonstrates control structures in PowerShell

.DESCRIPTION
    If/Else, Switch, Loops and more
#>

# If/ElseIf/Else
$Temperature = 22

if ($Temperature -lt 0) {
    Write-Host "It's very cold!"
}
elseif ($Temperature -lt 15) {
    Write-Host "It's cool"
}
elseif ($Temperature -lt 25) {
    Write-Host "Pleasant temperature"
}
else {
    Write-Host "It's warm!"
}

# Switch Statement
$Day = "Monday"

switch ($Day) {
    "Monday"    { Write-Host "Week start!" }
    "Friday"    { Write-Host "Almost weekend!" }
    "Saturday"  { Write-Host "Weekend!" }
    "Sunday"    { Write-Host "Weekend!" }
    default     { Write-Host "Regular weekday" }
}

# For loop
Write-Host "`nFor loop:"
for ($i = 1; $i -le 5; $i++) {
    Write-Host "  Iteration $i"
}

# ForEach loop
Write-Host "`nForEach loop:"
$Numbers = 1..5
foreach ($Number in $Numbers) {
    $Square = $Number * $Number
    Write-Host "  $Number² = $Square"
}

# While loop
Write-Host "`nWhile loop:"
$Counter = 1
while ($Counter -le 3) {
    Write-Host "  Counter: $Counter"
    $Counter++
}

# Do-While loop
Write-Host "`nDo-While loop:"
$Value = 1
do {
    Write-Host "  Value: $Value"
    $Value++
} while ($Value -le 3)

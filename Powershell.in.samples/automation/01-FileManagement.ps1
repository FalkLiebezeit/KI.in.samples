<#
.SYNOPSIS
    File Management Automation

.DESCRIPTION
    Examples for automated file management tasks
#>

# Create working directory (temporary for demo)
$DemoPath = Join-Path $env:TEMP "PowerShell-Demo"
if (-not (Test-Path $DemoPath)) {
    New-Item -ItemType Directory -Path $DemoPath | Out-Null
}

Write-Host "=== Creating Files and Folders ==="
Write-Host "Demo Path: $DemoPath"

# Create multiple folders
$Ordner = @("Documents", "Pictures", "Archive", "Logs")
foreach ($Ordner in $Ordner) {
    $OrdnerPfad = Join-Path $DemoPath $Ordner
    if (-not (Test-Path $OrdnerPfad)) {
        New-Item -ItemType Directory -Path $OrdnerPfad | Out-Null
        Write-Host "  Created: $Ordner"
    }
}

# Create test files
Write-Host "`n=== Creating Test Files ==="
$Dateien = @(
    @{Name="document1.txt"; Inhalt="Test Document 1"}
    @{Name="document2.txt"; Inhalt="Test Document 2"}
    @{Name="image1.jpg"; Inhalt="Fake Image 1"}
    @{Name="image2.png"; Inhalt="Fake Image 2"}
    @{Name="log1.log"; Inhalt="Log Entry 1"}
)

foreach ($Datei in $Dateien) {
    $DateiPfad = Join-Path $DemoPath $Datei.Name
    Set-Content -Path $DateiPfad -Value $Datei.Inhalt
    Write-Host "  Created: $($Datei.Name)"
}

# Sort files by type
Write-Host "`n=== Sorting Files by Type ==="
Get-ChildItem -Path $DemoPath -File | ForEach-Object {
    $ZielOrdner = switch ($_.Extension) {
        ".txt" { "Documents" }
        {$_ -in ".jpg", ".png"} { "Pictures" }
        ".log" { "Logs" }
        default { "Archive" }
    }
    
    $ZielPfad = Join-Path $DemoPath $ZielOrdner
    Move-Item -Path $_.FullName -Destination $ZielPfad -Force
    Write-Host "  Moved: $($_.Name) -> $ZielOrdner"
}

# File statistics
Write-Host "`n=== File Statistics ==="
$AlleDateien = Get-ChildItem -Path $DemoPath -Recurse -File
Write-Host "Total number of files: $($AlleDateien.Count)"

$NachOrdner = $AlleDateien | Group-Object {Split-Path $_.DirectoryName -Leaf}
$NachOrdner | ForEach-Object {
    Write-Host "  $($_.Name): $($_.Count) file(s)"
}

# Find old files (Demo: older than 0 days = all)
Write-Host "`n=== Identifying Old Files ==="
$AlteDateien = Get-ChildItem -Path $DemoPath -Recurse -File | 
    Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-0) }

$AlteDateien | ForEach-Object {
    Write-Host "  Old: $($_.FullName) (Modified: $($_.LastWriteTime))"
}

# Compress files
Write-Host "`n=== Archiving Folder ==="
$ArchivPfad = Join-Path $env:TEMP "PowerShell-Demo-Archive.zip"
if (Test-Path $ArchivPfad) {
    Remove-Item $ArchivPfad -Force
}

Compress-Archive -Path $DemoPath -DestinationPath $ArchivPfad
Write-Host "Archive created: $ArchivPfad"
$ArchivGroesse = (Get-Item $ArchivPfad).Length / 1KB
Write-Host "Archive size: $([math]::Round($ArchivGroesse, 2)) KB"

# Cleanup
Write-Host "`n=== Cleanup ==="
Write-Host "Demo files remain at: $DemoPath"
Write-Host "Archive: $ArchivPfad"
Write-Host "To delete use: Remove-Item '$DemoPath' -Recurse -Force"

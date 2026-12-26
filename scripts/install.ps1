param(
    [ValidateSet("all", "cursor", "claude")]
    [string]$Target = "all",

    [ValidateSet("copy", "link")]
    [string]$Mode = "copy"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$SkillsSource = Join-Path $RepoRoot "skills"

function Install-Item {
    param(
        [string]$SourcePath,
        [string]$DestPath,
        [string]$InstallMode
    )

    if (Test-Path $DestPath) {
        Remove-Item -Path $DestPath -Recurse -Force
    }

    if ($InstallMode -eq "link") {
        New-Item -ItemType SymbolicLink -Path $DestPath -Target $SourcePath | Out-Null
        Write-Host "[LINK] $DestPath -> $SourcePath"
    } else {
        Copy-Item -Path $SourcePath -Destination $DestPath -Recurse -Force
        Write-Host "[COPY] $SourcePath -> $DestPath"
    }
}

function Sync-Target {
    param(
        [string]$Name,
        [string]$SkillsDestRoot
    )

    Write-Host "`n=== Syncing to $Name ($Mode) ===" -ForegroundColor Cyan

    New-Item -ItemType Directory -Path $SkillsDestRoot -Force | Out-Null

    Get-ChildItem -Path $SkillsSource -Directory | ForEach-Object {
        $skillFile = Join-Path $_.FullName "SKILL.md"
        if (Test-Path $skillFile) {
            $dest = Join-Path $SkillsDestRoot $_.Name
            Install-Item -SourcePath $_.FullName -DestPath $dest -InstallMode $Mode
        }
    }
}

$targets = @()
if ($Target -eq "all" -or $Target -eq "cursor") {
    $targets += @{
        Name   = "Cursor"
        Skills = Join-Path $HOME ".cursor\skills"
    }
}
if ($Target -eq "all" -or $Target -eq "claude") {
    $targets += @{
        Name   = "Claude Code"
        Skills = Join-Path $HOME ".claude\skills"
    }
}

foreach ($t in $targets) {
    Sync-Target -Name $t.Name -SkillsDestRoot $t.Skills
}

Write-Host "`nDone." -ForegroundColor Green

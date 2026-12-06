# Run the triage skill on every sample and save the results to results/.
# Usage: .\run-samples.ps1   (needs Claude Code CLI, logged in)
$ErrorActionPreference = 'Stop'
# Read the CLI's UTF-8 output as UTF-8 (Windows PowerShell 5.1 defaults to the ANSI code page).
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force results | Out-Null
$samples = Get-ChildItem samples\alerts, samples\notices -Filter *.md | Where-Object { $_.Name -notlike '*.expected.md' }
foreach ($s in $samples) {
    $rel = (Resolve-Path -Relative $s.FullName).TrimStart('.', '\').Replace('\', '/')
    Write-Host "== $rel"
    claude -p "/triage $rel (Print the result only. Do not write files.)" --allowedTools Read Glob Grep | Out-File -Encoding utf8 ("results/" + $s.BaseName + ".md")
}
Write-Host "DONE"

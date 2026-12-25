<#
.SYNOPSIS
  Sanitizes exported n8n workflow JSON files for public publication.
.DESCRIPTION
  Reads exported n8n workflow JSON files from -SourceDir, strips instance-specific
  metadata, applies literal and regex replacements from -ConfigPath (see
  sanitize.example.json), validates the resulting JSON, and writes clean files to -OutDir.
.EXAMPLE
  .\scripts\sanitize-workflows.ps1 -SourceDir ..\backups\v2.1 -OutDir .\workflows -ConfigPath ..\sanitize.local.json
#>
param(
  [Parameter(Mandatory = $true)][string]$SourceDir,
  [Parameter(Mandatory = $true)][string]$OutDir,
  [Parameter(Mandatory = $true)][string]$ConfigPath
)

$ErrorActionPreference = 'Stop'
if (-not (Test-Path $ConfigPath)) {
  throw "Config file not found: $ConfigPath (copy scripts/sanitize.example.json to create your local map)."
}

$cfg = Get-Content $ConfigPath -Raw -Encoding UTF8 | ConvertFrom-Json
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$files = Get-ChildItem -Path $SourceDir -Filter '*.json' | Sort-Object Name
$count = 0

foreach ($f in $files) {
  $raw = Get-Content $f.FullName -Raw -Encoding UTF8 | ConvertFrom-Json
  $obj = if ($raw.workflow) { $raw.workflow } else { $raw }

  $clean = [ordered]@{
    name = $obj.name
    description = $obj.description
    nodes = $obj.nodes
    connections = $obj.connections
    settings = $obj.settings
  }
  if ($obj.nodeGroups) { $clean.nodeGroups = $obj.nodeGroups }
  if ($obj.tags) { $clean.tags = $obj.tags }

  foreach ($n in $clean.nodes) {
    if ($n.PSObject.Properties.Name -contains 'webhookId') {
      $n.PSObject.Properties.Remove('webhookId')
    }
  }

  $json = $clean | ConvertTo-Json -Depth 25
  foreach ($r in $cfg.literals) {
    $json = $json.Replace([string]$r.from, [string]$r.to)
  }
  foreach ($rx in $cfg.regexes) {
    $json = [regex]::Replace($json, [string]$rx.pattern, [string]$rx.to)
  }

  # Validate resulting JSON parses cleanly
  $null = $json | ConvertFrom-Json

  [System.IO.File]::WriteAllText((Join-Path $OutDir $f.Name), $json, [System.Text.Encoding]::UTF8)
  $count++
}

Write-Output "Sanitized $count workflow(s) into $OutDir"

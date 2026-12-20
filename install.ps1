[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("ran-watercolor", "ran-mouri-chibi", "porco-rosso-chibi", "mitsuha-miyamizu-chibi")]
    [string]$Pet
)

$ErrorActionPreference = "Stop"
$Source = Join-Path $PSScriptRoot "pets\$Pet"
$CodexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME ".codex" }
$Files = @("pet.json", "spritesheet.webp")
foreach ($Name in $Files) {
    $File = Get-Item -LiteralPath (Join-Path $Source $Name)
    if ($File.PSIsContainer -or $File.Length -eq 0) { throw "Invalid package file: $Name" }
}

$Manifest = Get-Content -LiteralPath (Join-Path $Source "pet.json") -Raw -Encoding UTF8 | ConvertFrom-Json
if ($Manifest.id -cnotmatch '^[a-z0-9][a-z0-9-]*$' -or $Manifest.spritesheetPath -cne "spritesheet.webp") {
    throw "Invalid pet.json for $Pet"
}

$Destination = Join-Path $CodexHome "pets\$($Manifest.id)"
New-Item -ItemType Directory -Path $Destination -Force | Out-Null
foreach ($Name in $Files) {
    Copy-Item -LiteralPath (Join-Path $Source $Name) -Destination $Destination -Force
}
Write-Host "Installed $($Manifest.displayName) to $Destination"
Write-Host "Fully quit and restart Codex Desktop."

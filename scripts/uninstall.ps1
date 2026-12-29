# Removes the OpenCode Desktop stash plugin.
#   irm https://get.eshayat.com/opencode-stash/scripts/uninstall.ps1 | iex
$ErrorActionPreference = "Stop"

$ConfigDir = if ($env:OPENCODE_CONFIG_DIR) { $env:OPENCODE_CONFIG_DIR } else { Join-Path $HOME ".config\opencode" }
$Target = Join-Path $ConfigDir "plugins\stash"

if (Test-Path $Target) {
    foreach ($File in "plugin.toml", "init.js") {
        $Path = Join-Path $Target $File
        if (Test-Path $Path) { Remove-Item -Force $Path }
    }
    if (-not (Get-ChildItem -Force $Target)) { Remove-Item -Force $Target }
    Write-Host "removed stash from $Target"
    Write-Host "restart OpenCode Desktop"
}
else {
    Write-Host "stash was not found at $Target"
}

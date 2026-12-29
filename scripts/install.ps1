# Installs or updates the OpenCode Desktop stash plugin.
#   irm https://get.eshayat.com/opencode-stash/scripts/install.ps1 | iex
$ErrorActionPreference = "Stop"

$BaseUrl = if ($env:STASH_BASE_URL) { $env:STASH_BASE_URL } else { "https://get.eshayat.com/opencode-stash" }
$ConfigDir = if ($env:OPENCODE_CONFIG_DIR) { $env:OPENCODE_CONFIG_DIR } else { Join-Path $HOME ".config\opencode" }
$Target = Join-Path $ConfigDir "plugins\stash"
$TempDir = Join-Path ([System.IO.Path]::GetTempPath()) "opencode-stash-$([System.Guid]::NewGuid())"

# Windows PowerShell 5.1 may not offer TLS 1.2 by default.
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

try {
    New-Item -ItemType Directory -Force -Path $TempDir | Out-Null

    # Download both files before touching an existing install.
    foreach ($File in "plugin.toml", "init.js") {
        Invoke-WebRequest -UseBasicParsing -Uri "$BaseUrl/plugin/$File" -OutFile (Join-Path $TempDir $File)
    }

    New-Item -ItemType Directory -Force -Path $Target | Out-Null
    Copy-Item -Force -Path (Join-Path $TempDir "*") -Destination $Target

    Write-Host "installed stash to $Target"
    Write-Host "quit OpenCode Desktop, open it again, and allow the plugin when asked"
}
finally {
    if (Test-Path $TempDir) {
        Remove-Item -Recurse -Force $TempDir
    }
}

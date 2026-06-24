#requires -version 5
$ErrorActionPreference = "Stop"

$Repo = "pAIrprogio/vitrine"
$InstallDir = if ($env:VITRINE_INSTALL_DIR) { $env:VITRINE_INSTALL_DIR } else { "$env:LOCALAPPDATA\Programs\vitrine" }

$os = "windows"
switch ($env:PROCESSOR_ARCHITECTURE) {
  "ARM64"  { $arch = "arm64" }
  "AMD64"  { $arch = "x64" }
  default  { Write-Error "Unsupported arch: $env:PROCESSOR_ARCHITECTURE"; exit 1 }
}

$binary = "vitrine-${os}-${arch}.exe"
$url = "https://github.com/$Repo/releases/latest/download/$binary"

Write-Host "Downloading $url"
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
Invoke-WebRequest -Uri $url -OutFile "$InstallDir\vitrine.exe"

Write-Host "Installed vitrine to $InstallDir\vitrine.exe"
$path = [Environment]::GetEnvironmentVariable("Path", "User")
if ($path -notlike "*$InstallDir*") {
  Write-Host "Add $InstallDir to your PATH"
}

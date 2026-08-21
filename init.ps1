$ErrorActionPreference = "Stop"

$repoUrl = "https://github.com/trongbang86/nvim-lite.git"
$cloneDir = Join-Path $HOME ".config\nvim"
$nvimConfigDir = Join-Path $env:LOCALAPPDATA "nvim"

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw "winget is required. Install App Installer from the Microsoft Store first."
}

$packages = @(
    "Git.Git",
    "Neovim.Neovim",
    "BurntSushi.ripgrep.MSVC",
    "sharkdp.fd",
    "junegunn.fzf",
    "GoLang.Go",
    "OpenJS.NodeJS.LTS"
)

foreach ($package in $packages) {
    Write-Host "==> Installing $package"
    winget install --id $package --exact --accept-package-agreements --accept-source-agreements
}

$env:Path = [Environment]::GetEnvironmentVariable("Path", "Machine") + ";" +
    [Environment]::GetEnvironmentVariable("Path", "User")

if (-not (Test-Path (Join-Path $cloneDir ".git"))) {
    if ((Test-Path $cloneDir) -and (Get-ChildItem $cloneDir -Force | Select-Object -First 1)) {
        throw "Refusing to overwrite existing non-empty directory: $cloneDir"
    }
    New-Item -ItemType Directory -Force -Path (Split-Path $cloneDir) | Out-Null
    git clone $repoUrl $cloneDir
} else {
    Write-Host "==> Config already cloned at $cloneDir"
}

# Neovim on Windows reads %LOCALAPPDATA%\nvim. Keep the requested clone in
# ~/.config/nvim and expose it through a directory junction.
if ($nvimConfigDir -ne $cloneDir -and -not (Test-Path $nvimConfigDir)) {
    New-Item -ItemType Junction -Path $nvimConfigDir -Target $cloneDir | Out-Null
}

npm install --global tree-sitter-cli

Write-Host ""
Write-Host "==> Done. Config: $cloneDir"
Write-Host "==> Open a new PowerShell, then launch nvim."

<# Instruction
0. Finish all available Windows updates
1. Install PowerShell 7
2. Start an elevated Powershell prompt, run `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Force`, then run this script
#>

# Check for winget
try {
    # Powershell try-catch works only when the error is terminating
    Get-Command winget -ErrorAction Stop
}
catch {
    Write-Host "Winget not found, please update the `App Installer` in Microsoft Store!"
    exit 1
}

# Install packages
Write-Host "Installing winget packages..."
$packages = @(
    "BurntSushi.ripgrep.MSVC",
    "charmbracelet.glow",
    "dandavison.delta",
    "Fastfetch-cli.Fastfetch",
    "FiloSottile.age",
    "Genymobile.scrcpy",
    "gerardog.gsudo",
    "hpjansson.Chafa",
    "jdx.mise",
    "jftuga.less",
    "jqlang.jq",
    "junegunn.fzf",
    "libvips.libvips",
    "MikeFarah.yq",
    "okibcn.nano",
    "sharkdp.fd",
    "SQLite.SQLite"
    "Starship.Starship",
    "tldr-pages.tlrc",
    "twpayne.chezmoi"
)

foreach ($package in $packages) {
    winget install --id=$package -e --accept-package-agreements --accept-source-agreements --source winget
}

# fzf bindings
Install-Module -Name PSFzf -Repository PSGallery -Scope CurrentUser -Force

# Setup Chezmoi
chezmoi init --apply --force regunakyle

mise install

wsl.exe --install -d archlinux

Write-Host "Installation finished! You should install GUI apps and fonts manually."


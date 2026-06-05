# Claude Code + Warp Setup Script
# Run this once on a new machine to restore your Claude Code defaults

$claudeDir = "$env:USERPROFILE\.claude"
$settingsFile = "$claudeDir\settings.json"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# 1. Ensure ~/.claude exists
if (-not (Test-Path $claudeDir)) {
    New-Item -ItemType Directory -Path $claudeDir | Out-Null
    Write-Host "Created $claudeDir"
}

# 2. Copy settings
Copy-Item "$scriptDir\settings.json" $settingsFile -Force
Write-Host "Copied settings.json to $settingsFile"

# 3. Install jq (required by Warp plugin)
if (-not (Get-Command jq -ErrorAction SilentlyContinue)) {
    Write-Host "Installing jq..."
    winget install --id jqlang.jq -e --source winget
} else {
    Write-Host "jq already installed: $(jq --version)"
}

# 4. Add Warp marketplace and install plugin
Write-Host "Adding Warp marketplace..."
claude plugin marketplace add warpdotdev/claude-code-warp

Write-Host "Installing Warp plugin..."
claude plugin install warp@claude-code-warp

Write-Host ""
Write-Host "Setup complete. Start a new Warp session and run 'claude' to begin."

# Antigravity Plugin Installer (PowerShell)
param(
    [switch]$SkipMCP,
    [string]$FigmaToken = $env:FIGMA_ACCESS_TOKEN
)

$ErrorActionPreference = "Stop"

$repoRoot = $PSScriptRoot
$pluginDir = Join-Path $HOME ".gemini\config\plugins\dev-agents-plugin"
$agentsDir = Join-Path $HOME ".gemini\config\agents"

Write-Host "Installing Dev Agents Plugin into Antigravity..." -ForegroundColor Cyan

# Create destination directories
New-Item -ItemType Directory -Force -Path "$pluginDir\agents", "$pluginDir\skills", $agentsDir | Out-Null

# Copy manifests
Copy-Item -Force "$repoRoot\plugin.json" "$pluginDir\plugin.json"
Copy-Item -Force "$repoRoot\installed_version.json" "$pluginDir\installed_version.json"

# Copy skills
Copy-Item -Recurse -Force "$repoRoot\skills\*" "$pluginDir\skills\"

# Copy agent definitions to plugin and global agents directory
$agentFolders = Get-ChildItem -Directory "$repoRoot\agents"
foreach ($folder in $agentFolders) {
    $agentFile = Join-Path $folder.FullName "agent.md"
    if (Test-Path $agentFile) {
        $destFilePlugin = Join-Path "$pluginDir\agents" "$($folder.Name).md"
        $destFileGlobal = Join-Path $agentsDir "$($folder.Name).md"
        Copy-Item -Force $agentFile $destFilePlugin
        Copy-Item -Force $agentFile $destFileGlobal
        Write-Host "  -> Installed agent: $($folder.Name)" -ForegroundColor Green
    }
}

Write-Host "`nPlugin successfully installed into: $pluginDir" -ForegroundColor Green
Write-Host "Antigravity will automatically detect and load these agents and skills." -ForegroundColor Cyan

# Optional / Automatic MCP Setup
if (-not $SkipMCP) {
    Write-Host "`nConfiguring and verifying MCP servers..." -ForegroundColor Cyan
    $mcpSetupScript = Join-Path $repoRoot "setup_mcp.ps1"
    if (Test-Path $mcpSetupScript) {
        & $mcpSetupScript -FigmaToken $FigmaToken
    }
}

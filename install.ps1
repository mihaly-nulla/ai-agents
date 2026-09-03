<#
.SYNOPSIS
    Antigravity Dev-Agents Plugin & Environment Installer (PowerShell)
.DESCRIPTION
    Installs agents, skills, and MCP configurations into Antigravity (~/.gemini/config/).
    Supports both Copy Mode (standard) and Dev/Symlink Mode (live workspace links).
.PARAMETER Dev
    Creates symbolic links / directory junctions so local changes in this repo reflect live in Antigravity.
.PARAMETER Update
    Performs a `git pull --ff-only` prior to installing/updating.
.PARAMETER SkipMCP
    Skips the automatic MCP environment and server setup.
.PARAMETER FigmaToken
    Optional Figma access token for MCP server configuration.
.PARAMETER UnityVersion
    Target Unity documentation version for MCP server (default: 6).
#>
param(
    [switch]$Dev,
    [switch]$Symlink,
    [switch]$Update,
    [switch]$SkipMCP,
    [string]$FigmaToken = $env:FIGMA_ACCESS_TOKEN,
    [string]$UnityVersion = "6"
)

$ErrorActionPreference = "Stop"

$repoRoot = $PSScriptRoot
$isDevMode = $Dev -or $Symlink

Write-Host "`n=== Antigravity Dev-Agents Plugin Installer ===" -ForegroundColor Cyan
if ($isDevMode) {
    Write-Host "[Mode: Dev / Live Symlinks]" -ForegroundColor Magenta
} else {
    Write-Host "[Mode: Standard Copy]" -ForegroundColor Green
}

# 1. Update from git if requested
if ($Update) {
    Write-Host "`n[1/4] Pulling latest repository updates..." -ForegroundColor Yellow
    try {
        git -C "$repoRoot" pull --ff-only
        Write-Host "      Repository updated to latest commit." -ForegroundColor Green
    } catch {
        Write-Warning "      Could not perform git pull: $_"
    }
}

# 2. Setup Destination Directories
$configRoot = Join-Path $HOME ".gemini\config"
$pluginDir = Join-Path $configRoot "plugins\dev-agents-plugin"
$agentsDir = Join-Path $configRoot "agents"

Write-Host "`n[2/4] Initializing destination directories..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path "$pluginDir\agents", $agentsDir | Out-Null

# 3. Install Plugin Manifests & Skills
Write-Host "`n[3/4] Installing plugin manifests and procedural skills..." -ForegroundColor Yellow

Copy-Item -Force "$repoRoot\plugin.json" "$pluginDir\plugin.json"
Copy-Item -Force "$repoRoot\installed_version.json" "$pluginDir\installed_version.json"

$destSkillsDir = Join-Path $pluginDir "skills"

if ($isDevMode) {
    # If already a junction pointing to this repo, nothing to do
    $isCurrentJunction = $false
    if (Test-Path $destSkillsDir) {
        $item = Get-Item $destSkillsDir
        if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
            if ($item.Target -contains "$repoRoot\skills" -or $item.Target -eq "$repoRoot\skills") {
                $isCurrentJunction = $true
            } else {
                $item.Delete()
            }
        } else {
            Remove-Item -Recurse -Force $destSkillsDir
        }
    }
    
    if (-not $isCurrentJunction) {
        New-Item -ItemType Junction -Path $destSkillsDir -Target "$repoRoot\skills" | Out-Null
        Write-Host "      Created live link: $destSkillsDir -> $repoRoot\skills" -ForegroundColor Green
    } else {
        Write-Host "      Live link already configured: $destSkillsDir -> $repoRoot\skills" -ForegroundColor Green
    }
} else {
    # If switching from dev junction to standard copy mode, delete junction first (does NOT delete target files)
    if (Test-Path $destSkillsDir) {
        $item = Get-Item $destSkillsDir
        if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
            Write-Host "      Removing existing junction link to switch to copy mode..." -ForegroundColor DarkGray
            $item.Delete()
        }
    }

    if (-not (Test-Path $destSkillsDir)) {
        New-Item -ItemType Directory -Force -Path $destSkillsDir | Out-Null
    }

    # If it's already a junction pointing to source, copying into itself would lock files
    $isReparse = $false
    if (Test-Path $destSkillsDir) {
        $item = Get-Item $destSkillsDir
        if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
            $isReparse = $true
        }
    }

    if (-not $isReparse) {
        Copy-Item -Recurse -Force "$repoRoot\skills\*" "$destSkillsDir\"
        Write-Host "      Copied skills to: $destSkillsDir" -ForegroundColor Green
    } else {
        Write-Host "      Skills already live-linked via junction." -ForegroundColor Green
    }
}

# 4. Install Agent Personas
Write-Host "`n[4/4] Installing specialized agent personas..." -ForegroundColor Yellow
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

Write-Host "`n Plugin & Agents installed successfully into: $pluginDir" -ForegroundColor Green
Write-Host "Antigravity will automatically detect all personas and procedural playbooks." -ForegroundColor Cyan

# 5. MCP Setup
if (-not $SkipMCP) {
    Write-Host "`nConfiguring and verifying MCP servers..." -ForegroundColor Cyan
    $mcpSetupScript = Join-Path $repoRoot "setup_mcp.ps1"
    if (Test-Path $mcpSetupScript) {
        & $mcpSetupScript -FigmaToken $FigmaToken -UnityVersion $UnityVersion
    }
}

Write-Host "`nSetup complete! You're ready to build with Antigravity.`n" -ForegroundColor Green

<#
.SYNOPSIS
    Antigravity Dev-Agents Plugin & Environment Installer (PowerShell)
.DESCRIPTION
    Installs agents, skills, rules, and MCP configurations into Antigravity (~/.gemini/config/).
    Supports both Copy Mode (standard) and Dev/Symlink Mode (live workspace links).
.PARAMETER Dev
    Creates symbolic links / directory junctions so local changes in this repo reflect live in Antigravity.
.PARAMETER Update
    Performs a `git pull --ff-only` prior to installing/updating.
.PARAMETER SkipMCP
    Skips the automatic MCP environment and server setup.
.PARAMETER SkipUnity
    Skips Unity CLI and Unity Antigravity skills/plugin setup.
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
    [switch]$SkipUnity,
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
    Write-Host "`n[1/5] Pulling latest repository updates..." -ForegroundColor Yellow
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
$rulesDir = Join-Path $pluginDir "rules"

Write-Host "`n[2/5] Initializing destination directories..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path "$pluginDir\agents", $agentsDir, $rulesDir | Out-Null

# 3. Install Plugin Manifests & Skills
Write-Host "`n[3/5] Installing plugin manifests and procedural skills..." -ForegroundColor Yellow

Copy-Item -Force "$repoRoot\plugin.json" "$pluginDir\plugin.json"
Copy-Item -Force "$repoRoot\installed_version.json" "$pluginDir\installed_version.json"

$destSkillsDir = Join-Path $pluginDir "skills"

if ($isDevMode) {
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

# 4. Install Universal Rules (AGENTS.md)
Write-Host "`n[4/5] Installing universal rules..." -ForegroundColor Yellow
if (Test-Path "$repoRoot\rules\AGENTS.md") {
    Copy-Item -Force "$repoRoot\rules\AGENTS.md" "$rulesDir\AGENTS.md"
    Write-Host "      Installed universal rules: $rulesDir\AGENTS.md" -ForegroundColor Green
}

# 5. Install Agent Personas
Write-Host "`n[5/5] Installing specialized agent personas..." -ForegroundColor Yellow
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

Write-Host "`n Plugin, Rules & Agents installed successfully into: $pluginDir" -ForegroundColor Green
Write-Host "Antigravity will automatically detect all personas, procedural playbooks, and planning standards." -ForegroundColor Cyan

# 6. MCP Setup
if (-not $SkipMCP) {
    Write-Host "`nConfiguring and verifying MCP servers..." -ForegroundColor Cyan
    $mcpSetupScript = Join-Path $repoRoot "setup_mcp.ps1"
    if (Test-Path $mcpSetupScript) {
        & $mcpSetupScript -FigmaToken $FigmaToken -UnityVersion $UnityVersion
    }
}

# 7. Unity CLI & Antigravity Unity Skills
if (-not $SkipUnity) {
    Write-Host "`nConfiguring Unity CLI & Antigravity Unity skills..." -ForegroundColor Cyan
    $unityBinDir = Join-Path $env:LOCALAPPDATA "Unity\bin"
    if ((Test-Path $unityBinDir) -and ($env:PATH -notlike "*$unityBinDir*")) {
        $env:PATH = "$unityBinDir;$env:PATH"
    }
    if (-not (Get-Command unity -ErrorAction SilentlyContinue)) {
        Write-Host "      Unity CLI not found. Installing via unity.com/install.ps1..." -ForegroundColor Yellow
        try {
            Invoke-RestMethod "https://unity.com/install.ps1" | Invoke-Expression
            if (Test-Path $unityBinDir) { $env:PATH = "$unityBinDir;$env:PATH" }
        } catch {
            Write-Warning "      Could not install Unity CLI automatically: $_"
        }
    }
    if (Get-Command unity -ErrorAction SilentlyContinue) {
        try {
            unity skill install antigravity -y
            if (Get-Command agy -ErrorAction SilentlyContinue) {
                agy plugin install https://github.com/Unity-Technologies/unity-agent-plugin
            } else {
                Write-Host "      Note: 'agy' not in PATH. Unity skills installed; install the Unity plugin in Antigravity > Customizations > Plugins if needed." -ForegroundColor DarkGray
            }
        } catch {
            Write-Warning "      Unity skills/plugin setup encountered an issue: $_"
        }
    }
}

Write-Host "`nSetup complete! You're ready to build with Antigravity.`n" -ForegroundColor Green

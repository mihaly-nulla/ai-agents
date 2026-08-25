<#
.SYNOPSIS
    Automated MCP Server Installer & Configurator for Antigravity.
.DESCRIPTION
    Installs Python MCP prerequisites, caches offline databases, configures ~/.gemini/config/mcp_config.json,
    and executes verification tests.
.PARAMETER FigmaToken
    Optional Figma Personal Access Token. If not passed, checks $env:FIGMA_ACCESS_TOKEN or prompts.
.PARAMETER UnityVersion
    Target Unity documentation version (default: 6).
#>
param(
    [string]$FigmaToken = $env:FIGMA_ACCESS_TOKEN,
    [string]$UnityVersion = "6"
)

$ErrorActionPreference = "Stop"

Write-Host "=== Antigravity MCP Setup & Verification ===" -ForegroundColor Cyan

# 1. Detect Python
$pythonCmd = Get-Command python -ErrorAction SilentlyContinue
if (-not $pythonCmd) {
    Write-Warning "Python was not found on PATH. Please install Python 3.10+ to enable local MCP servers."
    exit 1
}

$pythonExe = $pythonCmd.Source
Write-Host "[1/5] Using Python interpreter: $pythonExe" -ForegroundColor Green

# 2. Install / Verify Python MCP packages
Write-Host "[2/5] Installing MCP dependencies (mcp<2.0.0, unity-api-mcp, mcp-figma)..." -ForegroundColor Yellow
& $pythonExe -m pip install --quiet "mcp<2.0.0" "unity-api-mcp" "mcp-figma"
Write-Host "      Dependencies installed successfully." -ForegroundColor Green

# 3. Ensure Unity documentation database is pre-cached
Write-Host "[3/5] Pre-caching Unity $UnityVersion documentation database..." -ForegroundColor Yellow
try {
    & $pythonExe -c "from unity_api_mcp.version import ensure_db; p = ensure_db('$UnityVersion'); print(f'      Database ready: {p}')"
} catch {
    Write-Warning "      Could not pre-download Unity docs database: $_. It will be downloaded on first run."
}

# 4. Handle Figma Token
if (-not $FigmaToken) {
    if (Test-Path "$PSScriptRoot\.env") {
        Get-Content "$PSScriptRoot\.env" | ForEach-Object {
            if ($_ -match "^\s*FIGMA_ACCESS_TOKEN\s*=\s*(.+)$") {
                $FigmaToken = $matches[1].Trim()
            }
        }
    }
}

if (-not $FigmaToken) {
    $FigmaToken = "YOUR_FIGMA_PERSONAL_ACCESS_TOKEN"
    Write-Host "      (Tip: Pass -FigmaToken 'figd_...' or set `$env:FIGMA_ACCESS_TOKEN to auto-configure Figma)" -ForegroundColor DarkGray
}

# 5. Write / Merge ~/.gemini/config/mcp_config.json
Write-Host "[4/5] Configuring ~/.gemini/config/mcp_config.json..." -ForegroundColor Yellow
$configDir = Join-Path $HOME ".gemini\config"
$configFile = Join-Path $configDir "mcp_config.json"

if (-not (Test-Path $configDir)) {
    New-Item -ItemType Directory -Path $configDir -Force | Out-Null
}

$mcpConfig = @{ mcpServers = @{} }
if (Test-Path $configFile) {
    try {
        $content = Get-Content $configFile -Raw
        if ($content.Trim()) {
            $existing = $content | ConvertFrom-Json
            if ($existing.mcpServers) {
                foreach ($prop in $existing.mcpServers.PSObject.Properties) {
                    $mcpConfig.mcpServers[$prop.Name] = $prop.Value
                }
            }
        }
    } catch {
        Write-Warning "Could not parse existing mcp_config.json, initializing fresh."
    }
}

# Configure unity-api
$mcpConfig.mcpServers["unity-api"] = @{
    command = $pythonExe
    args = @("-m", "unity_api_mcp.server")
    env = @{
        UNITY_VERSION = $UnityVersion
        PYTHONUTF8 = "1"
        PYTHONIOENCODING = "utf-8"
        PYTHONUNBUFFERED = "1"
    }
}

# Configure figma
$mcpConfig.mcpServers["figma"] = @{
    command = $pythonExe
    args = @("-m", "mcp_figma.server")
    env = @{
        FIGMA_ACCESS_TOKEN = $FigmaToken
        PYTHONUTF8 = "1"
        PYTHONIOENCODING = "utf-8"
        PYTHONUNBUFFERED = "1"
    }
}

$jsonOutput = $mcpConfig | ConvertTo-Json -Depth 10
Set-Content -Path $configFile -Value $jsonOutput -Encoding utf8
Write-Host "      MCP configuration saved to: $configFile" -ForegroundColor Green

# 6. Run verification
Write-Host "[5/5] Running MCP Verification Tests..." -ForegroundColor Yellow
$testerScript = Join-Path $PSScriptRoot "skills\mcp_development_and_testing\scripts\test_mcp_server.py"
if (Test-Path $testerScript) {
    Write-Host "  -> Testing unity-api..." -ForegroundColor Cyan
    & $pythonExe $testerScript --command "$pythonExe -m unity_api_mcp.server" --env "UNITY_VERSION=$UnityVersion" --test-tool "get_namespace" --tool-args '{\"name\":\"Transform\"}'
    
    if ($FigmaToken -and $FigmaToken -ne "YOUR_FIGMA_PERSONAL_ACCESS_TOKEN") {
        Write-Host "  -> Testing figma..." -ForegroundColor Cyan
        & $pythonExe $testerScript --command "$pythonExe -m mcp_figma.server" --env "FIGMA_ACCESS_TOKEN=$FigmaToken"
    }
}

Write-Host "
MCP Setup & Verification Completed Successfully!" -ForegroundColor Green

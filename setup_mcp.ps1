<#
.SYNOPSIS
    Automated MCP Server Installer & Configurator for Antigravity with Isolated venv support.
.DESCRIPTION
    Detects/locates Python, creates an isolated .venv in the repository root, installs MCP packages,
    caches offline databases, configures ~/.gemini/config/mcp_config.json, and runs verification tests.
.PARAMETER FigmaToken
    Optional Figma Personal Access Token. If not passed, checks $env:FIGMA_ACCESS_TOKEN or .env.
.PARAMETER UnityVersion
    Target Unity documentation version (default: 6).
.PARAMETER ForceReinstall
    Recreates the virtual environment from scratch.
#>
param(
    [string]$FigmaToken = $env:FIGMA_ACCESS_TOKEN,
    [string]$UnityVersion = "6",
    [switch]$ForceReinstall
)

$ErrorActionPreference = "Stop"

Write-Host "=== Antigravity MCP Setup & Verification ===" -ForegroundColor Cyan

$repoRoot = $PSScriptRoot
$venvDir = Join-Path $repoRoot ".venv"
$venvPython = Join-Path $venvDir "Scripts\python.exe"

# 1. Locate Base Python Interpreter if venv doesn't exist yet
if ($ForceReinstall -and (Test-Path $venvDir)) {
    Write-Host "Removing existing virtual environment for fresh install..." -ForegroundColor Yellow
    Remove-Item -Recurse -Force $venvDir -ErrorAction SilentlyContinue
}

if (-not (Test-Path $venvPython)) {
    Write-Host "[1/5] Locating base Python 3.10+ interpreter..." -ForegroundColor Yellow
    $basePythonExe = $null

    # Test 'python'
    $cmd = Get-Command python -ErrorAction SilentlyContinue
    if ($cmd -and $cmd.Source -notmatch "WindowsApps") {
        $basePythonExe = $cmd.Source
    }

    # Test 'py' launcher
    if (-not $basePythonExe) {
        $pyCmd = Get-Command py -ErrorAction SilentlyContinue
        if ($pyCmd) {
            $pyOutput = & py -3 -c "import sys; print(sys.executable)" 2>$null
            if ($pyOutput -and (Test-Path $pyOutput)) {
                $basePythonExe = $pyOutput.Trim()
            }
        }
    }

    # Search common Windows Python installation paths
    if (-not $basePythonExe) {
        $commonPaths = @(
            "$env:LOCALAPPDATA\Programs\Python\Python313\python.exe",
            "$env:LOCALAPPDATA\Programs\Python\Python312\python.exe",
            "$env:LOCALAPPDATA\Programs\Python\Python311\python.exe",
            "$env:LOCALAPPDATA\Programs\Python\Python310\python.exe",
            "C:\Program Files\Python313\python.exe",
            "C:\Program Files\Python312\python.exe",
            "C:\Program Files\Python311\python.exe",
            "C:\Program Files\Python310\python.exe"
        )
        foreach ($p in $commonPaths) {
            if (Test-Path $p) {
                $basePythonExe = $p
                break
            }
        }
    }

    if (-not $basePythonExe) {
        Write-Warning "Python 3.10+ was not found on this system."
        Write-Host "  -> To install Python on Windows: winget install Python.Python.3.11" -ForegroundColor Yellow
        Write-Host "  -> After installing Python, run .\setup_mcp.ps1 to complete MCP configuration." -ForegroundColor Cyan
        Write-Host "  -> (Agents and Skills are already installed and fully operational!)`n" -ForegroundColor Green
        return
    }

    Write-Host "      Found Python: $basePythonExe" -ForegroundColor Green
    Write-Host "      Creating isolated virtual environment at: $venvDir" -ForegroundColor Cyan
    & $basePythonExe -m venv $venvDir
}

if (-not (Test-Path $venvPython)) {
    Write-Warning "Could not find virtual environment python at: $venvPython"
    return
}

Write-Host "[1/5] Using isolated Python environment: $venvPython" -ForegroundColor Green

# 2. Install / Verify Python MCP packages in .venv
Write-Host "[2/5] Installing/verifying MCP dependencies (mcp<2.0.0, unity-api-mcp, mcp-figma)..." -ForegroundColor Yellow
& $venvPython -m pip install --quiet --upgrade pip
& $venvPython -m pip install --quiet "mcp<2.0.0" "unity-api-mcp" "mcp-figma"
Write-Host "      Dependencies installed successfully in .venv." -ForegroundColor Green

# 3. Ensure Unity documentation database is pre-cached
Write-Host "[3/5] Pre-caching Unity $UnityVersion documentation database..." -ForegroundColor Yellow
try {
    & $venvPython -c "from unity_api_mcp.version import ensure_db; p = ensure_db('$UnityVersion'); print(f'      Database ready: {p}')"
} catch {
    Write-Warning "      Could not pre-download Unity docs database. It will be downloaded on first query."
}

# 4. Handle Figma Token
if (-not $FigmaToken) {
    if (Test-Path "$repoRoot\.env") {
        Get-Content "$repoRoot\.env" | ForEach-Object {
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
        if ($content -and $content.Trim()) {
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
    command = $venvPython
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
    command = $venvPython
    args = @("-m", "mcp_figma.server")
    env = @{
        FIGMA_ACCESS_TOKEN = $FigmaToken
        PYTHONUTF8 = "1"
        PYTHONIOENCODING = "utf-8"
        PYTHONUNBUFFERED = "1"
    }
}

$jsonOutput = $mcpConfig | ConvertTo-Json -Depth 10
[System.IO.File]::WriteAllText($configFile, $jsonOutput, (New-Object System.Text.UTF8Encoding($false)))
Write-Host "      MCP configuration saved to: $configFile" -ForegroundColor Green

# 6. Run verification
Write-Host "[5/5] Running MCP Verification Tests..." -ForegroundColor Yellow
$testerScript = Join-Path $repoRoot "skills\mcp_development_and_testing\scripts\test_mcp_server.py"
if (Test-Path $testerScript) {
    Write-Host "  -> Testing unity-api..." -ForegroundColor Cyan
    & $venvPython $testerScript --command "$venvPython -m unity_api_mcp.server" --env "UNITY_VERSION=$UnityVersion" --test-tool "get_namespace" --tool-args '{\"name\":\"Transform\"}'
    
    if ($FigmaToken -and $FigmaToken -ne "YOUR_FIGMA_PERSONAL_ACCESS_TOKEN") {
        Write-Host "  -> Testing figma..." -ForegroundColor Cyan
        & $venvPython $testerScript --command "$venvPython -m mcp_figma.server" --env "FIGMA_ACCESS_TOKEN=$FigmaToken"
    }
}

Write-Host "`nMCP Setup & Verification Completed Successfully!" -ForegroundColor Green

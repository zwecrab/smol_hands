# smol_hands setup (Windows). Run from repo root:
#   powershell -ExecutionPolicy Bypass -File scripts/setup.ps1
# Run it again after it installs anything: new tools are only on PATH in a new terminal.
$ErrorActionPreference = "Stop"
$script:installed = $false

function Need($cmd, $wingetId) {
    if (Get-Command $cmd -ErrorAction SilentlyContinue) {
        Write-Host "$cmd found"
        return
    }
    Write-Host "Installing $wingetId ..."
    winget install --id $wingetId -e --accept-source-agreements --accept-package-agreements
    if ($LASTEXITCODE -ne 0) { throw "winget failed to install $wingetId (exit $LASTEXITCODE)" }
    $script:installed = $true
}

Need git          "Git.Git"
Need uv           "astral-sh.uv"
Need node         "OpenJS.NodeJS.LTS"
Need llama-server "ggml.llamacpp"

if ($script:installed) {
    Write-Host "`nTools were installed. Close this terminal, open a new one, and run this script again.`n"
    exit 0
}

uv sync
if ($LASTEXITCODE -ne 0) { throw "uv sync failed (exit $LASTEXITCODE)" }

if (-not (Test-Path ".claude/skills/unlazy")) {
    git clone --depth 1 https://github.com/Leonxlnx/unlazy .claude/skills/unlazy
    if ($LASTEXITCODE -ne 0) { throw "could not clone the unlazy skill (exit $LASTEXITCODE)" }
}

Write-Host @"

Setup done. Start the default model in a second terminal:
  llama-server -hf bartowski/Qwen_Qwen3-VL-4B-Instruct-GGUF:Q4_K_M --port 8080
Then:
  uv run smolhands hw --json
  uv run smolhands bench --tier auto --quick
"@

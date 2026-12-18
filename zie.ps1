#Requires -Version 5.1
<#
  push-vulndump.ps1 — commit and push a VulnDump folder to GitHub
  Requires: git, GitHub CLI (gh), authenticated via `gh auth login`
#>
[CmdletBinding()]
param(
    [string]$Source   = "C:\Users\rose\AppData\Local\Potassium\workspace\VulnDump",
    [string]$RepoName = "vulndump",
    [string]$Owner    = "",
    [string]$Branch   = "main",
    [switch]$Public,
    [switch]$UseLfs,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

function Fail($msg) { Write-Host "ERROR: $msg" -ForegroundColor Red; exit 1 }
function Step($msg) { Write-Host "==> $msg" -ForegroundColor Cyan }

# ---- prerequisites -------------------------------------------
if (-not (Test-Path -LiteralPath $Source -PathType Container)) { Fail "source folder not found: $Source" }
$Source = (Resolve-Path -LiteralPath $Source).Path
if (-not (Get-ChildItem -LiteralPath $Source -Force -ErrorAction SilentlyContinue)) { Fail "source folder is empty" }

foreach ($tool in @("git", "gh")) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
        Fail "$tool not found on PATH. Install git (git-scm.com) and gh (cli.github.com)."
    }
}

gh auth status 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Fail "gh is not authenticated. Run: gh auth login" }

# ---- inventory -----------------------------------------------
$files = Get-ChildItem -LiteralPath $Source -Recurse -File -Force |
         Where-Object { $_.FullName -notmatch "\\\.git\\" }
$totalBytes = ($files | Measure-Object -Property Length -Sum).Sum
Write-Host ("Source: {0}" -f $Source)
Write-Host ("Files:  {0}  ({1:N1} MB)" -f $files.Count, ($totalBytes / 1MB))

$oversize = $files | Where-Object { $_.Length -gt 90MB }
if ($oversize) {
    Write-Host "Files over GitHub's 90MB soft limit:" -ForegroundColor Yellow
    $oversize | ForEach-Object { Write-Host ("  {0:N1} MB  {1}" -f ($_.Length/1MB), $_.Name) -ForegroundColor Yellow }
    if (-not $UseLfs) {
        Fail "rerun with -UseLfs, or delete the large .rbxlx files"
    }
}

if ($DryRun) {
    Write-Host "Dry run — nothing pushed." -ForegroundColor Green
    exit 0
}

# ---- repo ----------------------------------------------------
Push-Location -LiteralPath $Source
try {
    $full = if ($Owner) { "$Owner/$RepoName" } else { $RepoName }

    if (-not (Test-Path -LiteralPath ".git")) {
        Step "initializing repository"
        git init -b $Branch | Out-Null

        @"
# VulnDump artifacts
*.rbxlx.lock
*.log
*.tmp
"@ | Set-Content -LiteralPath ".gitignore" -Encoding utf8
    }

    # local identity, only if unset
    if (-not (git config user.email)) {
        $email = (gh api user --jq .email 2>$null)
        if (-not $email) { $email = "vulndump@users.noreply.github.com" }
        git config user.email $email | Out-Null
    }
    if (-not (git config user.name)) { git config user.name "VulnDump" | Out-Null }

    if ($UseLfs) {
        if (-not (Get-Command git-lfs -ErrorAction SilentlyContinue)) { Fail "git-lfs not installed" }
        Step "configuring git-lfs"
        git lfs install --local | Out-Null
        git lfs track "*.rbxlx" "*.rbxm" "*.bytecode" | Out-Null
        git add .gitattributes | Out-Null
    }

    # create repo if it does not exist
    gh repo view $full 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Step "creating repo $full"
        $vis = if ($Public) { "--public" } else { "--private" }
        gh repo create $full $vis --disable-wiki | Out-Null
    }

    $httpsUrl = gh repo view $full --json url --jq .url
    $cloneUrl = "$httpsUrl.git"

    git remote get-url origin 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        git remote add origin $cloneUrl
    } else {
        git remote set-url origin $cloneUrl
    }

    # ---- commit ----------------------------------------------
    Step "staging"
    git add -A

    $staged = git diff --cached --name-only
    if (-not $staged) {
        Write-Host "No changes to commit." -ForegroundColor Green
    } else {
        $stagedCount = ($staged | Measure-Object).Count
        $msg = "dump {0:yyyy-MM-dd HH:mm} — {1} files" -f (Get-Date), $stagedCount
        Step "committing $stagedCount file(s)"
        git commit -m $msg | Out-Null
    }

    # ---- push ------------------------------------------------
    Step "pushing to $full ($Branch)"
    git push -u origin $Branch
    if ($LASTEXITCODE -ne 0) {
        Write-Host "fast-forward failed, retrying with --force-with-lease" -ForegroundColor Yellow
        git push -u origin $Branch --force-with-lease
        if ($LASTEXITCODE -ne 0) { Fail "push failed" }
    }

    Write-Host ""
    Write-Host "Done: $httpsUrl" -ForegroundColor Green
}
finally {
    Pop-Location
}
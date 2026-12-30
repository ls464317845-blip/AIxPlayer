param(
  [ValidateSet('check', 'trigger', 'status', 'watch', 'download')]
  [string]$Action = 'check',
  [string]$Branch = '',
  [switch]$SkipCheck,
  [switch]$EnableProFeatures,
  [switch]$IncludeLogs,
  [string]$RunId = '',
  [string]$OutputDir = 'build\ios-ci'
)

$ErrorActionPreference = 'Stop'
$RepoRoot = Split-Path -Parent $PSScriptRoot
Set-Location $RepoRoot

function Assert-LastExitCode([string]$StepName) {
  if ($LASTEXITCODE -ne 0) {
    throw "$StepName failed with exit code $LASTEXITCODE"
  }
}

function Invoke-LocalPrecheck {
  Write-Host '=== 1/3 Checking required iOS files ===' -ForegroundColor Cyan
  $requiredFiles = @(
    'ios\Podfile',
    'ios\Runner\Info.plist',
    'ios\Runner\AppDelegate.swift',
    'ios\Runner.xcodeproj\project.pbxproj',
    '.github\workflows\build-ios.yml'
  )
  foreach ($f in $requiredFiles) {
    if (-not (Test-Path $f)) {
      throw "Missing required iOS file: $f"
    }
  }

  Write-Host '=== 2/3 Running flutter analyze ===' -ForegroundColor Cyan
  flutter analyze
  Assert-LastExitCode 'flutter analyze'

  Write-Host '=== 3/3 Running flutter test (single-isolate) ===' -ForegroundColor Cyan
  flutter test --no-pub --concurrency=1
  Assert-LastExitCode 'flutter test'

  Write-Host 'Local precheck passed!' -ForegroundColor Green
}

function Resolve-TargetBranch {
  if ($Branch) { return $Branch }
  $current = (git rev-parse --abbrev-ref HEAD).Trim()
  Assert-LastExitCode 'git rev-parse'
  return $current
}

function Resolve-LatestRunId {
  if ($RunId) { return $RunId }
  $id = (gh run list --workflow build-ios.yml --limit 1 --json databaseId --jq '.[0].databaseId').Trim()
  Assert-LastExitCode 'gh run list'
  if (-not $id) {
    throw 'No workflow runs found for build-ios.yml'
  }
  return $id
}

switch ($Action) {
  'check' {
    Invoke-LocalPrecheck
  }
  'trigger' {
    if (-not $SkipCheck) {
      Invoke-LocalPrecheck
    }
    $targetBranch = Resolve-TargetBranch
    $dirty = git status --porcelain
    if ($dirty) {
      Write-Warning 'Working tree has uncommitted changes. GitHub Actions builds from the remote branch, so commit & push before triggering if needed.'
    }
    $proVal = if ($EnableProFeatures) { 'true' } else { 'false' }
    Write-Host "Triggering build-ios.yml on ref '$targetBranch' (enable_pro_features=$proVal)..." -ForegroundColor Cyan
    gh workflow run build-ios.yml --ref $targetBranch -f "enable_pro_features=$proVal"
    Assert-LastExitCode 'gh workflow run'
    Start-Sleep -Seconds 3
    gh run list --workflow build-ios.yml --limit 3
  }
  'status' {
    gh run list --workflow build-ios.yml --limit 5
    Assert-LastExitCode 'gh run list'
  }
  'watch' {
    $id = Resolve-LatestRunId
    Write-Host "Watching run $id..." -ForegroundColor Cyan
    gh run watch $id
  }
  'download' {
    $id = Resolve-LatestRunId
    if (Test-Path $OutputDir) {
      Remove-Item -Recurse -Force $OutputDir
    }
    New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null

    Write-Host "Downloading unsigned IPA from run $id to $OutputDir..." -ForegroundColor Cyan
    gh run download $id -n aix-player-ios-unsigned-ipa -D $OutputDir
    if ($IncludeLogs) {
      Write-Host "Downloading diagnostic logs from run $id..." -ForegroundColor Cyan
      gh run download $id -n aix-player-ios-logs -D (Join-Path $OutputDir 'logs')
    }
    Get-ChildItem -Path $OutputDir -Recurse -File | Select-Object FullName, Length
  }
}

param(
    [string]$Apk = (Join-Path $HOME 'Downloads\Scribd_16.24_Local_PDF_Test.apk')
)
$ErrorActionPreference = 'Stop'
$repo = 'lyonbegin/webrtcsignal'
$branch = 'test/scribd-original-sdk32-emulator-20261127'
$workflow = 'scribd-original-sdk32-emulator.yml'
$tag = 'scribd-sdk32-user-test-input-20261127'
$expected = '1a9e0893ac5cc8af7cb91bf9c2e3852157421c9a8f4207e7d41ca2b14a889d43'
$name = 'Scribd_16.24_Local_PDF_Test.apk'
function Run-Gh {
    param([string[]]$Arguments)
    & gh @Arguments
    if ($LASTEXITCODE -ne 0) { throw "GitHub CLI command failed: $($Arguments[0])" }
}
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) { throw 'Install GitHub CLI and authenticate with gh auth login.' }
if (-not (Test-Path -LiteralPath $Apk -PathType Leaf)) { throw 'Select the already downloaded SDK32 test APK with -Apk.' }
$Apk = (Resolve-Path -LiteralPath $Apk).Path
if ((Split-Path -Leaf $Apk) -cne $name) { throw 'Unexpected APK filename.' }
if ((Get-FileHash -LiteralPath $Apk -Algorithm SHA256).Hash.ToLowerInvariant() -ne $expected) { throw 'APK SHA256 mismatch. Nothing uploaded.' }
$visibility = Run-Gh -Arguments @('repo','view',$repo,'--json','visibility','--jq','.visibility')
if ($visibility -ne 'PRIVATE') { throw 'Target is not private. Nothing uploaded.' }
$existing = & gh release view $tag -R $repo --json assets 2>$null
if ($LASTEXITCODE -ne 0) {
    Run-Gh -Arguments @('release','create',$tag,'-R',$repo,'--target',$branch,'--latest=false','--title','Private SDK32 test input','--notes','User-provided SDK32 test binary for normal login and viewer verification.')
    $existing = Run-Gh -Arguments @('release','view',$tag,'-R',$repo,'--json','assets')
}
$assets = ($existing | ConvertFrom-Json).assets
if (-not ($assets | Where-Object { $_.name -eq $name })) {
    Run-Gh -Arguments @('release','upload',$tag,$Apk,'-R',$repo)
}
$tempDir = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
New-Item -ItemType Directory -Path $tempDir | Out-Null
try {
    Run-Gh -Arguments @('release','download',$tag,'-R',$repo,'-p',$name,'-D',$tempDir)
    if ((Get-FileHash -LiteralPath (Join-Path $tempDir $name) -Algorithm SHA256).Hash.ToLowerInvariant() -ne $expected) { throw 'Private release verification failed. Workflow not dispatched.' }
    Write-Host 'PRIVATE_RELEASE_SHA256_VERIFIED'
    Run-Gh -Arguments @('workflow','run',$workflow,'-R',$repo,'--ref',$branch)
    Write-Host 'SDK32_WORKFLOW_DISPATCHED'
    Write-Host "https://github.com/$repo/actions"
} finally { Remove-Item -LiteralPath $tempDir -Recurse -Force }

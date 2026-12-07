$Uri = "https://github.com/EOS-Solutions/PSCiCdHelper/archive/refs/heads/main.zip"
$ErrorActionPreference = "Stop"

$CacheFolder = $env:LOCALAPPDATA
if (-not $CacheFolder) { $CacheFolder = $HOME }
$PsCiCdHelperIndexPath = Join-Path $CacheFolder ".eos-pscicdhelper"
$RequiresDownload = (-not [IO.File]::Exists($PsCiCdHelperIndexPath))
if (-not $RequiresDownload) {
    $RequiresDownload = [IO.File]::GetLastWriteTime($PsCiCdHelperIndexPath) -lt (Get-Date).AddDays(-1)
}
if (-not $RequiresDownload) {
    $ModulePath = ([string](Get-Content -LiteralPath $PsCiCdHelperIndexPath -Raw)).TrimEnd()
    $RequiresDownload = -not [IO.File]::Exists($ModulePath)
}

if ($RequiresDownload) {
    $TempRoot = [IO.Path]::GetTempPath()
    $TempFolder = Join-Path $TempRoot "PsCiCdHelper"
    $Filename = Join-Path $TempRoot "PsCiCdHelper-$([Guid]::NewGuid()).zip"
    Write-Host "Using temporary folder '$TempFolder'"
    if ([IO.Directory]::Exists($TempFolder)) { [IO.Directory]::Delete($TempFolder, $true) }
    try {
        Write-Host "Downloading from '$Uri'"
        Invoke-WebRequest -Uri $Uri -OutFile $Filename -Headers @{"Cache-Control" = "no-cache" } -ErrorAction Stop
        Expand-Archive -LiteralPath $Filename -DestinationPath $TempFolder -ErrorAction Stop
    }
    finally {
        if ([IO.File]::Exists($Filename)) { [IO.File]::Delete($Filename) }
    }
    $ModulePath = Join-Path (Join-Path $TempFolder "PSCiCdHelper-main") "PsCiCdHelper.psm1"
    if (-not [IO.File]::Exists($ModulePath)) {
        throw "Downloaded archive did not contain '$ModulePath'."
    }
}

if ($env:System_Debug) { $DebugPreference = 'Continue' }
Write-Host "Importing module from '$ModulePath'"
Import-Module "$ModulePath"
if ($RequiresDownload) {
    Set-Content -LiteralPath $PsCiCdHelperIndexPath -Value $ModulePath
}
Write-Output $ModulePath

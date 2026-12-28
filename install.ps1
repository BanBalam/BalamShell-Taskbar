#Requires -Version 5.1
<#
.SYNOPSIS
    Cleanly installs or updates Balam Shell from the latest GitHub Release.
.DESCRIPTION
    Downloads balam-shell.exe and SHA256SUMS.txt from BanBalam/BalamShell-Taskbar,
    verifies the SHA-256 digest, stops any running instance, replaces the
    installed binary in %LOCALAPPDATA%\Programs\BalamShell\ without touching
    your config.toml, deletes temporary files, and launches the updated shell.
#>
$ErrorActionPreference = 'Stop'

$repo = 'BanBalam/BalamShell-Taskbar'
$api = "https://api.github.com/repos/$repo/releases/latest"
$tmp = Join-Path $env:TEMP ("balam-shell-update-" + [guid]::NewGuid().ToString('N'))

try {
    Write-Host "Checking latest Balam Shell release..." -ForegroundColor Cyan
    $headers = @{ 'User-Agent' = 'BalamShell-Installer' }
    $rel = Invoke-RestMethod -Uri $api -Headers $headers -TimeoutSec 30
    $exeAsset = $rel.assets | Where-Object { $_.name -eq 'balam-shell.exe' } | Select-Object -First 1
    $sumAsset = $rel.assets | Where-Object { $_.name -eq 'SHA256SUMS.txt' } | Select-Object -First 1

    if (-not $exeAsset) {
        throw "No balam-shell.exe asset found in release $($rel.tag_name)."
    }

    New-Item -ItemType Directory -Force -Path $tmp | Out-Null
    $exePath = Join-Path $tmp 'balam-shell.exe'

    Write-Host "Downloading Balam Shell $($rel.tag_name)..." -ForegroundColor Cyan
    Invoke-WebRequest -Uri $exeAsset.browser_download_url -OutFile $exePath -Headers $headers -UseBasicParsing -TimeoutSec 120

    $actual = (Get-FileHash -Path $exePath -Algorithm SHA256).Hash.ToLowerInvariant()
    $expected = $null
    if ($exeAsset.digest -and $exeAsset.digest -match '^sha256:([0-9a-fA-F]{64})$') {
        $expected = $Matches[1].ToLowerInvariant()
    } elseif ($sumAsset) {
        $sumText = (Invoke-WebRequest -Uri $sumAsset.browser_download_url -Headers $headers -UseBasicParsing -TimeoutSec 30).Content
        if ($sumText -match '([0-9a-fA-F]{64})\s+\*?balam-shell\.exe') {
            $expected = $Matches[1].ToLowerInvariant()
        }
    }

    if (-not $expected) {
        throw "Could not verify SHA-256 digest for $($rel.tag_name); aborting."
    }
    if ($actual -ne $expected) {
        throw "SHA-256 mismatch! Expected $expected, got $actual."
    }
    Write-Host "SHA-256 verified ($actual)." -ForegroundColor Green

    Write-Host "Installing cleanly (replacing previous executable, keeping settings)..." -ForegroundColor Cyan
    $proc = Start-Process -FilePath $exePath -ArgumentList '--install' -PassThru
    if (-not $proc.WaitForExit(30000)) {
        throw "Installer timed out after 30 seconds."
    }
    if ($proc.ExitCode -ne 0) {
        throw "Installer exited with code $($proc.ExitCode)."
    }

    Write-Host "Balam Shell $($rel.tag_name) is installed and running." -ForegroundColor Green
} finally {
    if (Test-Path $tmp) {
        Remove-Item -Path $tmp -Recurse -Force -ErrorAction SilentlyContinue
    }
}

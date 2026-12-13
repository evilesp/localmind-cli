# LocalMind CLI — instalator dla Windows.
#   irm https://github.com/evilesp/localmind-cli/releases/latest/download/install.ps1 | iex
# Zmienne: $env:LOCALMIND_VERSION, $env:LOCALMIND_INSTALL_DIR
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

$base = if ($env:LOCALMIND_RELEASES) { $env:LOCALMIND_RELEASES } else { 'https://github.com/evilesp/localmind-cli/releases' }
$pl = (Get-UICulture).TwoLetterISOLanguageName -eq 'pl'
function Say($a, $b) { if ($pl) { Write-Host "  $a" } else { Write-Host "  $b" } }

Write-Host ''
Write-Host '  * LocalMind CLI' -ForegroundColor Cyan
Write-Host ''

$dir = if ($env:LOCALMIND_INSTALL_DIR) { $env:LOCALMIND_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA 'Programs\LocalMind' }
$url = if ($env:LOCALMIND_VERSION) { "$base/download/v$($env:LOCALMIND_VERSION)" } else { "$base/latest/download" }
# gotowy program jest dla x64; Windows na ARM uruchamia go przez emulację
$file = 'localmind-windows-x64.exe.gz'
$tmp = Join-Path ([IO.Path]::GetTempPath()) ("localmind-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $tmp, $dir | Out-Null
try {
  Say 'Pobieram LocalMind CLI...' 'Downloading LocalMind CLI...'
  Invoke-WebRequest -UseBasicParsing "$url/$file" -OutFile (Join-Path $tmp $file)
  Invoke-WebRequest -UseBasicParsing "$url/SHA256SUMS" -OutFile (Join-Path $tmp 'SHA256SUMS')

  Say 'Sprawdzam sume kontrolna...' 'Verifying the checksum...'
  $want = (Get-Content (Join-Path $tmp 'SHA256SUMS') | Where-Object { $_ -match "\s$([regex]::Escape($file))$" }) -replace '\s.*$', ''
  $got = (Get-FileHash -Algorithm SHA256 (Join-Path $tmp $file)).Hash.ToLower()
  if (-not $want -or $want.ToLower() -ne $got) { throw 'Checksum mismatch' }

  $exe = Join-Path $dir 'localmind.exe'
  if (Test-Path $exe) { Move-Item -Force $exe "$exe.old" }
  $in = [IO.File]::OpenRead((Join-Path $tmp $file))
  $gz = New-Object IO.Compression.GZipStream($in, [IO.Compression.CompressionMode]::Decompress)
  $out = [IO.File]::Create($exe)
  try { $gz.CopyTo($out) } finally { $out.Close(); $gz.Close(); $in.Close() }
  Remove-Item -Force "$exe.old" -ErrorAction SilentlyContinue
  $version = & $exe --version
  Say "Zainstalowano $version w $dir" "Installed $version in $dir"

  $path = [Environment]::GetEnvironmentVariable('Path', 'User')
  if (-not (($path -split ';') -contains $dir)) {
    [Environment]::SetEnvironmentVariable('Path', (($path.TrimEnd(';'), $dir) -join ';').TrimStart(';'), 'User')
    $env:Path = "$env:Path;$dir"
    Say 'Dodano do PATH - w nowych oknach terminala zadziala od razu.' 'Added to PATH - new terminal windows will find it.'
  }
  Write-Host ''
  Say 'Gotowe. Zacznij od:' 'Done. Start with:'
  Write-Host ''
  Write-Host '      localmind run qwen3:4b' -ForegroundColor Cyan
  Write-Host ''
} finally {
  Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
}

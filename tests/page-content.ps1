$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$html = Get-Content -Raw (Join-Path $root 'index.html')
$css = Get-Content -Raw (Join-Path $root 'styles.css')

if ($html -notmatch 'assets/wechat-qr.jpg') { throw 'QR image reference is missing.' }
if ($html -notmatch '扫一扫微信二维码') { throw 'Scanning instruction is missing.' }
if ($html -notmatch '<meta name="viewport"') { throw 'Viewport metadata is missing.' }
if ($css -notmatch 'max-width:\s*min\(86vw,\s*520px\)') { throw 'Responsive QR sizing is missing.' }

Write-Output 'Page content checks passed.'

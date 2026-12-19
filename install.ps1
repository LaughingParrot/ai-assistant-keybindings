# Installs the keymap into VS Code and the Antigravity IDE (Windows).
#   .\install.ps1                    core keymap only
#   .\install.ps1 -IncludePersonal   core + keybindings.personal.json
# Existing keybindings are backed up first. settings.json is NOT edited:
# add settings-snippet.json by hand (it is JSONC).
param([switch]$IncludePersonal)

function Read-Body($path) {
  $t = (Get-Content $path -Raw).TrimEnd()
  $open = $t.IndexOf('[')
  $close = $t.LastIndexOf(']')
  return $t.Substring($open + 1, $close - $open - 1).TrimEnd()
}

$core = Join-Path $PSScriptRoot 'keybindings.json'
if ($IncludePersonal) {
  $coreText = (Get-Content $core -Raw).TrimEnd()
  $head = $coreText.Substring(0, $coreText.LastIndexOf(']')).TrimEnd()
  $extra = (Read-Body (Join-Path $PSScriptRoot 'keybindings.personal.json')).TrimStart()
  $content = "$head,`n    $extra`n]`n"
} else {
  $content = Get-Content $core -Raw
}

$targets = @{
  'VS Code'         = "$env:APPDATA\Code\User"
  'Antigravity IDE' = "$env:APPDATA\Antigravity IDE\User"
}
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
foreach ($name in $targets.Keys) {
  $dir = $targets[$name]
  if (-not (Test-Path $dir)) { Write-Host "skip $name (not installed: $dir)"; continue }
  $dst = Join-Path $dir 'keybindings.json'
  if (Test-Path $dst) { Copy-Item $dst "$dst.bak-$stamp"; Write-Host "$name : backed up to keybindings.json.bak-$stamp" }
  [System.IO.File]::WriteAllText($dst, $content, (New-Object System.Text.UTF8Encoding($false)))
  Write-Host "$name : installed"
}
Write-Host "Now merge settings-snippet.json into settings.json in each app."

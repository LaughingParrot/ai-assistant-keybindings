# Installs keybindings.json into VS Code and the Antigravity IDE (Windows).
# Existing keybindings are backed up first; nothing is overwritten without a copy.
# settings.json is NOT edited: add settings-snippet.json by hand (it is JSONC).
$src = Join-Path $PSScriptRoot 'keybindings.json'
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
  Copy-Item $src $dst -Force
  Write-Host "$name : installed"
}
Write-Host "Now merge settings-snippet.json into settings.json in each app."

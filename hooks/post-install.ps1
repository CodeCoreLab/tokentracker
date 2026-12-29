# TokenTracker 安装后钩子：关闭上游应用内自带更新器，避免与外层签名更新器冲突。
$settingsPath = Join-Path $env:LOCALAPPDATA "TokenTracker\native-settings.json"
New-Item -ItemType Directory -Force -Path (Split-Path $settingsPath) | Out-Null
$settings = [ordered]@{}
if (Test-Path $settingsPath) {
    try {
        $old = Get-Content $settingsPath -Raw | ConvertFrom-Json
        foreach ($p in $old.PSObject.Properties) { $settings[$p.Name] = $p.Value }
    } catch {}
}
$settings["UpdateChecker.autoUpdateEnabled"] = $false
$settings | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $settingsPath -Encoding utf8

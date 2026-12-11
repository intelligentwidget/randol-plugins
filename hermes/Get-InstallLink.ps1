param([switch]$Open)

$ErrorActionPreference = 'Stop'
$manifestPath = Join-Path $PSScriptRoot '../plugins/randol-design/.mcp.json'
$server = (Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json).mcpServers.'randol-design'
$config = @{
    url = $server.url
    auth = 'oauth'
    oauth = @{ client_id = $server.oauth.clientId }
} | ConvertTo-Json -Compress

$encoded = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($config))
$encoded = $encoded.TrimEnd('=').Replace('+', '-').Replace('/', '_')
$link = "hermes://mcp/install?name=randol-design&config=$encoded"

if ($Open) {
    Start-Process $link
} else {
    $link
}

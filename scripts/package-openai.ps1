[CmdletBinding()]
param(
    [string] $OutputPath = (Join-Path $PSScriptRoot '../dist/randol-design-openai.zip')
)

$ErrorActionPreference = 'Stop'
$pluginRoot = (Resolve-Path (Join-Path $PSScriptRoot '../plugins/randol-design')).Path
$destination = [System.IO.Path]::GetFullPath($OutputPath)
$parent = [System.IO.Path]::GetDirectoryName($destination)
New-Item -ItemType Directory -Force -Path $parent | Out-Null
if (Test-Path -LiteralPath $destination) {
    throw "The package already exists at $destination. Choose a new output path or remove the previous package."
}

$files = @(
    Get-Item -LiteralPath (Join-Path $pluginRoot '.codex-plugin/plugin.json')
    Get-Item -LiteralPath (Join-Path $pluginRoot '.mcp.json')
    Get-ChildItem -LiteralPath (Join-Path $pluginRoot 'skills') -File -Recurse -Force
    Get-ChildItem -LiteralPath (Join-Path $pluginRoot 'assets') -File -Recurse -Force
)
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [System.IO.Compression.ZipFile]::Open($destination, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($file in $files) {
        $relative = [System.IO.Path]::GetRelativePath($pluginRoot, $file.FullName).Replace('\', '/')
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, $file.FullName, $relative) | Out-Null
    }
} finally {
    $archive.Dispose()
}
Write-Output "Created $destination"

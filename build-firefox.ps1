param(
    [Parameter(Mandatory)]
    [string] $OutputPath
)

$ErrorActionPreference = 'Stop'
$manifest = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot 'manifest.json') | ConvertFrom-Json -AsHashtable
$manifest.browser_specific_settings = @{
    gecko = @{
        id = 'batcavefullscreen@ariesyous'
        strict_min_version = '151.0'
        data_collection_permissions = @{ required = @('none') }
    }
}

$target = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputPath)
$archive = [IO.Compression.ZipFile]::Open($target, [IO.Compression.ZipArchiveMode]::Create)
try {
    $entry = $archive.CreateEntry('manifest.json')
    $writer = [IO.StreamWriter]::new($entry.Open())
    try {
        $writer.WriteLine(($manifest | ConvertTo-Json -Depth 8))
    } finally {
        $writer.Dispose()
    }
    [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
        $archive, (Join-Path $PSScriptRoot 'reader.css'), 'reader.css')
} finally {
    $archive.Dispose()
}

$ErrorActionPreference = 'Stop'
$updater = Join-Path $PSScriptRoot 'Update-VideoPlaylist.ps1'
$root = Join-Path ([IO.Path]::GetTempPath()) ([Guid]::NewGuid().ToString('N'))
$source = Join-Path $root 'source'
$lists = Join-Path $root 'lists'

try {
    $null = New-Item -ItemType Directory -Path $source, $lists
    $scanned = Join-Path $source 'A.mkv'
    $excluded = Join-Path $source 'B.mkv'
    $outside = Join-Path $root 'C [extra].mp4'
    $null = New-Item -ItemType File -Path $scanned, $excluded, $outside

    $options = @{
        DirectoriesFile = Join-Path $lists 'directories.txt'
        ExcludeFile = Join-Path $lists 'exclude.txt'
        IncludeFile = Join-Path $lists 'include.txt'
        OutputFile = Join-Path $root 'test.m3u'
        SortBy = 'Name'
    }
    Set-Content -LiteralPath $options.DirectoriesFile -Value '../source'
    Set-Content -LiteralPath $options.ExcludeFile -Value '../source/B.mkv'
    Set-Content -LiteralPath $options.IncludeFile -Value @(
        '"../C [extra].mp4"', '../source/B.mkv', '../source/A.mkv', '../C [extra].mp4'
    )

    $result = & $updater @options
    $lines = Get-Content -LiteralPath $options.OutputFile
    $expected = @('#EXTM3U', $scanned, $excluded, $outside)
    if ($result.Videos -ne 3 -or ($lines -join "`n") -cne ($expected -join "`n")) {
        throw "Unexpected playlist: $lines"
    }
}
finally {
    if (Test-Path -LiteralPath $root) {
        Remove-Item -LiteralPath $root -Recurse -Force
    }
}

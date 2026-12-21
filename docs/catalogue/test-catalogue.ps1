# Optional structural checks for the Markdown format in README.md.
$ErrorActionPreference = 'Stop'
$index = Get-Item -LiteralPath (Join-Path $PSScriptRoot 'README.md')
$files = @(Get-ChildItem -LiteralPath $PSScriptRoot -File -Filter '*.md' |
    Where-Object { $_.Name -ne $index.Name })
$prefixes = @{}
$registered = @{}
$ids = @{}
$headings = @{}
$linkCount = 0

function Get-CatalogueLines($Path) {
    $fenced = $false
    foreach ($line in Get-Content -LiteralPath $Path -Encoding UTF8) {
        if ($line -match '^\s*```') { $fenced = !$fenced; continue }
        if (!$fenced) { $line }
    }
}

foreach ($file in (@($index) + $files)) {
    $lines = @(Get-CatalogueLines $file.FullName)
    if ($file.FullName -eq $index.FullName) {
        foreach ($line in ($lines -match '^\|' -notmatch '^\| (Prefix |---)')) {
            if ($line -cnotmatch '^\| ([A-Z]+) \| \[[^\]]+\]\(([a-zA-Z0-9_-]+\.md)\) \| [^|]+ \|$') {
                throw "Invalid category row: $line"
            }
            $prefix = $Matches[1]
            $name = $Matches[2]
            if ($prefixes.ContainsKey($prefix) -or $registered.ContainsKey($name)) {
                throw "Duplicate category or prefix: $line"
            }
            $prefixes[$prefix] = $name
            $registered[$name] = $prefix
        }
    } else {
        if (!$registered.ContainsKey($file.Name)) { throw "Unlisted category: $file" }
        $rows = @($lines -match '^\|' -notmatch '^\| (ID |---)')
        if (!$rows.Count) { throw "Empty category: $file" }
        foreach ($row in $rows) {
            if ($row -cnotmatch '^\| ([A-Z]+\d{2,}) \| [^|]+ \| [^|]+ \| (Verified|Playable|Confirmed|Open)\b([^|]*)\|$') {
                throw "Invalid scenario in $file - $row"
            }
            $id = $Matches[1]
            $state = $Matches[2]
            $evidence = $Matches[3]
            if ($state -eq 'Verified' -and $evidence -notmatch '\]\([^)]+\)') {
                throw "Missing evidence link for $id"
            }
            if ($ids.ContainsKey($id)) { throw "Duplicate $id in $file and $($ids[$id])" }
            $ids[$id] = $file.Name
        }
    }

    $prose = ($lines -join "`n") -replace '`[^`\r\n]*`', ''
    foreach ($link in [regex]::Matches($prose, '\]\(([^)]+)\)')) {
        $href = $link.Groups[1].Value
        if ($href -match '^[a-z]+:') { continue }
        $path, $fragment = $href -split '#', 2
        $target = $file.FullName
        if ($path) {
            $target = (Get-Item -LiteralPath (Join-Path $file.DirectoryName $path)).FullName
        }
        if ($fragment) {
            if (!$headings.ContainsKey($target)) {
                $headings[$target] = @(Get-CatalogueLines $target |
                    Where-Object { $_ -match '^#+ ' } |
                    ForEach-Object { ($_ -replace '^#+ ', '').Trim().ToLowerInvariant() -replace '[^\p{L}\p{N}_ -]', '' -replace ' ', '-' })
            }
            if ($fragment -notin $headings[$target]) { throw "Missing anchor in $file - $href" }
        }
        $linkCount++
    }
}
if ($registered.Count -ne $files.Count) { throw 'Category index mismatch' }
if (!$files.Count) { Write-Output 'Catalogue inactive. No categories registered.' }
else { Write-Output "Checked categories: $($files.Count), scenarios: $($ids.Count), local links: $linkCount." }

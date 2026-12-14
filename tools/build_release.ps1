# Build the single MythicRankHUD ZIP with forward-slash entry names.
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = Split-Path -Parent $PSScriptRoot

$files = @(
    "Core.lua", "Announcer.lua", "EUI.lua", "EUINative.lua", "Locale.lua", "LocaleCN.lua", "MeetingStoneIntegration.lua", "MythicDetail.lua",
    "MythicDetailData.lua", "MythicDetailResources.lua", "MythicDetailStatistics.lua",
    "RankTarget.lua", "Region.lua", "RunSummary.lua", "Ceremony.lua", "Settings.lua", "Util.lua", "ManagerBridge.lua",
    "Media/Ceremony/victory_emblem.png", "Media/Ceremony/defeat_emblem.png",
    "Media/Ceremony/green_up_arrow_taper_mask.png", "Media/Ceremony/Victory.ogg",
    "Media/Ceremony/Defeat.ogg"
)

function Get-TocVersion($tocPath) {
    if (-not (Test-Path -LiteralPath $tocPath)) { throw "missing TOC: $tocPath" }
    $match = Select-String -LiteralPath $tocPath -Pattern '^##\s*Version:\s*(\S+)' |
        Select-Object -First 1
    if (-not $match) { throw "no ## Version line in $tocPath" }
    return $match.Matches[0].Groups[1].Value
}

$mainVersion = Get-TocVersion (Join-Path $root "MythicRankHUD.toc")

function New-PackageEntries($tocName, $tocPath) {
    $entries = [ordered]@{}
    $entries[$tocName] = $tocPath
    foreach ($name in $files) {
        $entries[$name] = Join-Path $root $name
    }
    return $entries
}

function New-AddonZip($zipPath, $folder, $entries) {
    if (Test-Path -LiteralPath $zipPath) { throw "Release ZIP already exists: $zipPath" }
    $zip = [System.IO.Compression.ZipFile]::Open($zipPath, 'Create')
    try {
        foreach ($entry in $entries.GetEnumerator()) {
            $source = $entry.Value
            if (-not (Test-Path -LiteralPath $source)) { throw "missing source file: $source" }
            $entryName = $folder + "/" + $entry.Key
            [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $zip, $source, $entryName, [System.IO.Compression.CompressionLevel]::Optimal)
        }
    } finally {
        $zip.Dispose()
    }
    Write-Output ("built " + $zipPath + " (" + ((Get-Item -LiteralPath $zipPath).Length) + " bytes)")
}

[void][System.IO.Directory]::CreateDirectory((Join-Path $root "releases"))
$mainEntries = New-PackageEntries "MythicRankHUD.toc" `
    (Join-Path $root "MythicRankHUD.toc")
New-AddonZip (Join-Path $root ("releases/MythicRankHUD_" + $mainVersion + ".zip")) `
    "MythicRankHUD" $mainEntries

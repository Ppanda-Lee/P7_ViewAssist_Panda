# Resolve names against the already packaged resource table. Replace only the
# compiled manifest in the unsigned build output, before zipalign and signing.
param([string]$Tools, [string]$Platform, [string]$Unsigned, [string]$Version, [int]$VersionCode)
$ErrorActionPreference='Stop'
$manifest=Join-Path $PSScriptRoot '..\AndroidManifest.xml'
$linked=Join-Path (Split-Path -Parent $Unsigned) 'manifest-only.apk'
& (Join-Path $Tools 'aapt2.exe') link -I $Platform -I $Unsigned --manifest $manifest --version-name $Version --version-code $VersionCode -o $linked
if ($LASTEXITCODE -ne 0) {throw 'Failed to link launcher manifest'}
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$src=[IO.Compression.ZipFile]::OpenRead($linked)
try {
    $compiled=$src.GetEntry('AndroidManifest.xml')
    if (!$compiled -or !$compiled.Length) {throw 'Empty launcher manifest'}
    $dst=[IO.Compression.ZipFile]::Open($Unsigned,[IO.Compression.ZipArchiveMode]::Update)
    try {
        $dst.GetEntry('AndroidManifest.xml').Delete()
        $entry=$dst.CreateEntry('AndroidManifest.xml')
        $read=$compiled.Open()
        try {
            $write=$entry.Open()
            try {$read.CopyTo($write)} finally {$write.Dispose()}
        } finally {$read.Dispose()}
    } finally {$dst.Dispose()}
} finally {$src.Dispose()}

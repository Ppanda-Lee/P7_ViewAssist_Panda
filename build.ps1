# Public build. Generates a fresh unsigned APK, without a private base APK or key.
param(
    [string]$Jdk=$env:JAVA_HOME,
    [string]$Platform=$env:P7_VA_ANDROID_JAR,
    [string]$Tools=$env:P7_VA_BUILD_TOOLS,
    [string]$Smali=$env:P7_SMALI_CLASSPATH,
    [switch]$TestOnly
)
$ErrorActionPreference='Stop'
Set-Location -LiteralPath $PSScriptRoot
if (!$Jdk) { throw 'Set JAVA_HOME to JDK 17' }
if (!$Platform) { $Platform=Join-Path $env:ANDROID_HOME 'platforms\android-35\android.jar' }
if (!(Test-Path -LiteralPath $Platform)) { throw 'Missing Android 35 android.jar' }
$env:JAVA_HOME=$Jdk
$bin=Join-Path $Jdk 'bin'
$version=(Get-Content app/version.txt -Raw).Trim()
if ($version -notmatch '^P(\d+)\.(\d+)\.(\d+)$') {throw 'Unexpected app/version.txt (expected P主.次.修)'}
if ([int]$Matches[2] -gt 99 -or [int]$Matches[3] -gt 99) {throw 'Minor/patch must be 00..99'}
$versionCode=[int]$Matches[1]*10000+[int]$Matches[2]*100+[int]$Matches[3]
$work=Join-Path $PSScriptRoot ('out\build-'+[guid]::NewGuid().ToString('N'))
$classes="$work\classes"
New-Item -ItemType Directory -Path $classes,"$work\dex","$work\stage" | Out-Null
function Assert-ExitCode([string]$step) {
    if ($LASTEXITCODE -ne 0) {throw "Failed step $step ($LASTEXITCODE)"}
}
$info=@"
package com.p7.addons;

public final class ReleaseInfo {
    public static final String VERSION = "$version";
    public static final int VERSION_CODE = $versionCode;
}
"@
Set-Content -Encoding ASCII "$work\ReleaseInfo.java" $info
$sources=@((Get-ChildItem app/src/com/p7/addons -Filter *.java -File | Sort-Object Name).FullName)
$sources+="$work\ReleaseInfo.java"
& "$bin\javac.exe" -encoding UTF-8 -nowarn -source 8 -target 8 -Xlint:-options -classpath $Platform -d $classes $sources
Assert-ExitCode 'compile'
$checks=Get-ChildItem tests -Filter '*Checks.java' -File
& "$bin\javac.exe" -encoding UTF-8 -classpath "$classes;$Platform" -d "$work\tests" $checks.FullName
Assert-ExitCode 'compile checks'
Copy-Item -LiteralPath 'app/base/smali' -Destination "$work\smali" -Recurse
& "$bin\java.exe" 'app/tools/PatchOverlay.java' "$work\smali"
Assert-ExitCode 'apply hooks'
foreach ($test in $checks) {
    & "$bin\java.exe" "-Dp7.smali=$work\smali" -cp "$work\tests;$classes;$Platform" ("com.p7.addons."+$test.BaseName)
    Assert-ExitCode $test.Name
}
if ($TestOnly) {return}
if (!$Tools) {$Tools=Join-Path $env:ANDROID_HOME 'build-tools\35.0.0'}
if (!$Smali) {throw 'Set P7_SMALI_CLASSPATH (smali 3.0.10 and dependencies)'}
& "$bin\jar.exe" --create --file "$work\addons.jar" --no-manifest -C $classes .
Assert-ExitCode 'jar'
& "$Tools\d8.bat" --min-api 29 --lib $Platform --output "$work\dex" "$work\addons.jar"
Assert-ExitCode 'D8'
& "$bin\java.exe" -cp $Smali com.android.tools.smali.smali.Main a "$work\smali" -o "$work\stage\classes.dex"
Assert-ExitCode 'assemble'
Copy-Item -LiteralPath "$work\dex\classes.dex" -Destination "$work\stage\classes2.dex"
Copy-Item -Path 'app/base/resources/*' -Destination "$work\stage" -Recurse
New-Item -ItemType Directory -Path "$work\stage\assets" | Out-Null
Copy-Item -LiteralPath app/artwork/left.png,app/artwork/right.png -Destination "$work\stage\assets"
$sizes=@{mdpi=48;hdpi=72;xhdpi=96;xxhdpi=144;xxxhdpi=192}
foreach ($size in $sizes.Keys) {
    $folder="$work\stage\res\mipmap-$size-v4"
    New-Item -ItemType Directory -Path $folder | Out-Null
    Copy-Item -LiteralPath ("app/artwork/panda-"+$sizes[$size]+".png") -Destination "$folder\ic_launcher.png"
}
& "$bin\jar.exe" --create --no-manifest --no-compress --file "$work\unsigned.zip" -C "$work\stage" .
Assert-ExitCode 'package'
& "$PSScriptRoot/app/tools/LinkManifest.ps1" $Tools $Platform "$work\unsigned.zip" $version $versionCode
$out="$work\P7_VA_$version-unsigned.apk"
& "$Tools\zipalign.exe" -p 4 "$work\unsigned.zip" $out
Assert-ExitCode 'zipalign'
Write-Output $out

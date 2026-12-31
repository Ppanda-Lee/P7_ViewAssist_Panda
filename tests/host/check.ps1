param($Jdk=$env:JAVA_HOME,$Platform=$env:P7_VA_ANDROID_JAR)
$ErrorActionPreference='Stop'
Set-Location "$PSScriptRoot/../.."
$dir="out/host"
New-Item -Type Directory -Force $dir|Out-Null
$v=(Get-Content app/version.txt -Raw).Trim()
$parts=$v.Substring(1).Split('.')
$code=[int]$parts[0]*10000+[int]$parts[1]*100+[int]$parts[2]
"package com.p7.addons; final class ReleaseInfo {static final String VERSION="""+$v+""";static final int VERSION_CODE="+$code+";}"|Set-Content "$dir/ReleaseInfo.java"
& "$Jdk/bin/javac.exe" -encoding UTF-8 -classpath $Platform -d $dir "$dir/ReleaseInfo.java" (Get-ChildItem app/src/com/p7/addons/*.java).FullName
if($LASTEXITCODE){throw 'compile'}
& "$Jdk/bin/javac.exe" -encoding UTF-8 -classpath "$dir;$Platform" -d $dir tests/PolicyChecks.java tests/ParkingChecks.java (Get-ChildItem tests/host/*.java).FullName
if($LASTEXITCODE){throw 'host compile'}
foreach ($row in 'lower','upper') {
    $trace=& "$Jdk/bin/java.exe" "-Dfile.encoding=UTF-8" -cp "$dir;$Platform" com.p7.addons.FieldRegression $row
    $trace
    if($LASTEXITCODE){throw "regressions ($row)"}
    if($row -eq 'lower'){$baseline=$trace}
    elseif(($baseline -join "`n") -cne ($trace -join "`n")){throw 'different results after changing side row'}
}
"PASS identical lower/upper results ($($trace.Count) lines each)"

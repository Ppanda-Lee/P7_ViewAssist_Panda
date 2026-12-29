param([Parameter(Mandatory)] [string] $Smali)
$base=Join-Path $Smali 'com/xiaopeng/qa/camera'
$edit=Get-Content -Raw -LiteralPath (Join-Path $base 'CameraOverlayService$BsdEditWindow$4.smali')
$service=Get-Content -Raw -LiteralPath (Join-Path $base 'CameraOverlayService.smali')
$assignment=($service -split '\.method private applyAssignment\(')[1] -split '\.end method' | Select-Object -First 1
if($edit -notmatch 'iput .*->panY:F'){Write-Output 'FAIL free crop discards Y';$bad=$true}
if(([regex]::Matches($assignment,'->updateSlotLabel\(')).Count -lt 2){Write-Output 'FAIL changing a persistent turn label requires rendering the host again';$bad=$true}
if($bad){throw 'patched overlay regressions'}

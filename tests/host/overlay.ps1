param([Parameter(Mandatory)] [string] $Smali)
$base=Join-Path $Smali 'com/xiaopeng/qa/camera'
$edit=Get-Content -Raw -LiteralPath (Join-Path $base 'CameraOverlayService$BsdEditWindow$4.smali')
$service=Get-Content -Raw -LiteralPath (Join-Path $base 'CameraOverlayService.smali')
$assignment=($service -split '\.method private applyAssignment\(')[1] -split '\.end method' | Select-Object -First 1
if($edit -notmatch 'iput .*->panY:F'){Write-Output 'FAIL free crop discards Y';$bad=$true}
if(([regex]::Matches($assignment,'->updateSlotLabel\(')).Count -lt 2){Write-Output 'FAIL changing a persistent turn label requires rendering the host again';$bad=$true}
# Both X buttons use this entry. A new lamp callback may arrive before the next BSD poll.
$close=(($service -split '\.method private closeOverlayFromButton\(\)V')[1] -split '\.end method')[0]
$pair=($close -split '(?m)^\s*:p7_regular_close\s*$')[0]
if($pair -notmatch '(?s)->dismissPassenger\(\)Z\s+move-result v0\s+if-eqz v0, :p7_regular_close\s+const/4 v0, 0x0\s+const/4 v2, 0x0\s+iput-boolean v0, p0, \S+->evtWarnLeft:Z\s+iput-boolean v0, p0, \S+->evtWarnRight:Z\s+goto/16 :p7_close_direction'){
    throw 'persistent X must clear pair requests and skip direction selection'
}
if($close -notmatch '(?s):p7_regular_close\s+.*?->slotPSide:.*?move-object v2, v0.*?:p7_close_direction\s+iput-object v2, p0, \S+->closeSuppressedDir:.*?->evtTurnLeft:Z.*?->evtTurnRight:Z.*?->hideAllSlots\(\)V.*?->updateCameraForSlots\(\)V'){
    throw 'ordinary X must retain direction suppression and both paths must tear down slots'
}
if($bad){throw 'patched overlay regressions'}

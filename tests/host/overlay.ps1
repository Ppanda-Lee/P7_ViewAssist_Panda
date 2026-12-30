param([Parameter(Mandatory)] [string] $Smali)
$base=Join-Path $Smali 'com/xiaopeng/qa/camera'
$edit=Get-Content -Raw -LiteralPath (Join-Path $base 'CameraOverlayService$BsdEditWindow$4.smali')
$service=Get-Content -Raw -LiteralPath (Join-Path $base 'CameraOverlayService.smali')
$transform=(($service -split '\.method private applySlotTransform\(')[1] -split '\.end method')[0]
$norm=(($service -split '\.method private static normSide\(')[1] -split '\.end method')[0]
# A null side falls through to LEFT. The add-on then returns without fixing
# the matrix, so a right host can show the left raw feed.
if($norm -match 'const-string v0, "LEFT"' -and $transform -match '(?s)->normSide.*?->setTransform.*?->apply\(' -and
   $transform -notmatch '(?s)invoke-static/range \{p2 \.\. p2\}, Lcom/p7/addons/BranchFisheyeHook;->isSide.*?move-result v4\s+if-nez v4, :p7_valid_side\s+return-void\s+:p7_valid_side\s+invoke-static/range .*?->normSide'){
    throw 'FAIL missing side falls through to LEFT and writes a raw matrix before the hook'
}
$hide=(($service -split '\.method private hideSlotWindow\(')[1] -split '\.end method')[0]
if($hide -notmatch '(?s)->removeOverlay\(\)V\s+const-string v0, "P"\s+invoke-static \{v0\}, Lcom/p7/addons/DewarpGles;->hidden' -or
   $hide -notmatch '(?s)->destroySecondaryWindow\(Z\)V\s+const-string v0, "S"\s+invoke-static \{v0\}, Lcom/p7/addons/DewarpGles;->hidden'){
    throw 'Clear the matching projection only after slot removal'
}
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

:begin
@echo off
SET VOLUME=%1 
IF "%1"=="" ( SET VOLUME=\\storage2.connectomes.utah.edu\Data\Volumes\RPC3)
IF /i "%1" == "RPC3" ( SET VOLUME=\\storage2.connectomes.utah.edu\Data\Volumes\RPC3)

SET GRID_STOSGROUP_NAME=Grid
SET STOS_DS=16
SET STOV_NAME=LinearSliceToVolume

@echo on

#title CreateBlobFilter
#nornir-build %VOLUME% CreateBlobFilter -Channels TEM -InputFilter Leveled -Levels 16,32,64 -OutputFilter Blob -Radius 9 -Median 7 -Max 3
title AlignSections
nornir-build %VOLUME% AlignSections -NumAdjacentSections 1 -Filters Leveled -UseMasks -Downsample 32 -Channels TEM -Center 450
title AssembleStosOverlays
nornir-build %VOLUME% AssembleStosOverlays -StosGroup StosBrute -Downsample 32 -StosMap PotentialRegistrationChain
title SelectBestRegistrationChain
nornir-build %VOLUME% SelectBestRegistrationChain -StosGroup StosBrute -Downsample 32 -InputStosMap PotentialRegistrationChain -OutputStosMap FinalStosMap
title RefineSectionAlignment
nornir-build %VOLUME% RefineSectionAlignment -InputGroup StosBrute -InputDownsample 32 -OutputGroup %GRID_STOSGROUP_NAME% -OutputDownsample 32 -Filter Leveled -Spacing 384 -CellArea 512 -Iterations 5 -MinUnmaskedCellArea 0.49 -MinAlignOverlap 0.25
title AssembleStosOverlays 
nornir-build %VOLUME% RefineSectionAlignment -InputGroup %GRID_STOSGROUP_NAME% -InputDownsample 32 -OutputGroup %GRID_STOSGROUP_NAME% -OutputDownsample 16 -Filter Leveled -CellArea 256 -Spacing 128 -MinUnmaskedCellArea 0.49 -MinAlignOverlap 0.25 -AngleRange 0 -Iterations 5
title SliceToVolume
nornir-build %VOLUME% LinearizeVolume -InputGroup %GRID_STOSGROUP_NAME% -InputDownsample %STOS_DS% -OutputGroup Linear -linear_factor 0.25
title SliceToVolume
nornir-build %VOLUME% SliceToVolume -Downsample %STOS_DS% -InputGroup Linear -OutputGroup %STOV_NAME%
title ScaleVolumeTransforms
nornir-build %VOLUME% ScaleVolumeTransforms -InputGroup %STOV_NAME% -InputDownsample %STOS_DS% -OutputDownsample 1
#title SliceToVolume
#nornir-build %VOLUME% SliceToVolume -Downsample 1 -InputGroup Linear -OutputGroup %STOV_NAME%
title CreateVikingXML
nornir-build %VOLUME% CreateVikingXML -OutputFile %STOV_NAME% -StosGroup %STOV_NAME%1 -StosMap SliceToVolume
title MosaicToVolume
nornir-build %VOLUME% MosaicToVolume -InputTransform Grid -OutputTransform ChannelToVolume -Channels SEM
title Assemble
nornir-build %VOLUME% Assemble -Channels (?!Registered) -Filters Leveled -Downsample 8 -NoInterlace -Transform ChannelToVolume -ChannelPrefix Registered_
title MosaicReport
nornir-build %VOLUME% MosaicReport -ContrastFilter Raw16 -AssembleFilter Leveled -AssembleDownsample 32 -Output VolumeReport
title AssembleTiles
#nornir-build %VOLUME% AssembleTiles -Channels SEM -Filters Leveled -Transform Grid -Shape 512,512
title CreateVikingXML
nornir-build %VOLUME% CreateVikingXML -OutputFile %STOV_NAME% -StosGroup %STOV_NAME%1 -StosMap SliceToVolume
title Export
nornir-build %VOLUME% ExportImages -Channels Registered_SEM -Filters Leveled -Downsample 8 -Output export 

:end
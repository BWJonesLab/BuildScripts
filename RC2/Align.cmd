:begin
@echo off
SET VOLUME=%1 
IF %1=="" ( SET VOLUME=\\internal.connectomes.utah.edu\Data\Volumes\RC2)
IF /i %1 == RC2 (
 SET VOLUME=\\internal.connectomes.utah.edu\Data\Volumes\RC2
 )
@echo on 

title CreateBlobFilter
nornir-build %VOLUME% CreateBlobFilter -Channels TEM -InputFilter Leveled -Levels 16,32,64 -OutputFilter Blob -Radius 9 -Median 7 -Max 3
title AlignSections
nornir-build %VOLUME% AlignSections -NumAdjacentSections 1 -Filters Blob -UseMasks -Downsample 64 -Channels TEM 
title AssembleStosOverlays
nornir-build %VOLUME% AssembleStosOverlays -StosGroup StosBrute -Downsample 64 -StosMap PotentialRegistrationChain
title SelectBestRegistrationChain
nornir-build %VOLUME% SelectBestRegistrationChain -StosGroup StosBrute -Downsample 64 -InputStosMap PotentialRegistrationChain -OutputStosMap FinalStosMap
title RefineSectionAlignment
nornir-build %VOLUME% RefineSectionAlignment -InputGroup StosBrute -InputDownsample 64 -OutputGroup Grid -OutputDownsample 32 -Filter Leveled -Spacing 512 -CellArea 1024 -Iterations 5 -MaxTravelForFinalization 2 -MinUnmaskedCellArea 0.24
title AssembleStosOverlays
nornir-build %VOLUME% AssembleStosOverlays -StosGroup Grid -Downsample 32 -StosMap FinalStosMap
title CreateVikingXML
nornir-build %VOLUME% CreateVikingXML -StosGroup Grid32 -StosMap FinalStosMap -OutputFile Grid32
title RefineSectionAlignment
nornir-build %VOLUME% RefineSectionAlignment -InputGroup Grid -InputDownsample 32 -OutputGroup Grid -OutputDownsample 16 -Filter Leveled -CellArea 256 -Spacing 192 -MinUnmaskedCellArea 0.49 -Iterations 5
title SliceToVolume
nornir-build %VOLUME% SliceToVolume -Downsample 16 -InputGroup Grid -OutputGroup SliceToVolume
title ScaleVolumeTransforms
nornir-build %VOLUME% ScaleVolumeTransforms -InputGroup SliceToVolume -InputDownsample 16 -OutputDownsample 1
title CreateVikingXML
nornir-build %VOLUME% CreateVikingXML -OutputFile SliceToVolume -StosGroup SliceToVolume1 -StosMap SliceToVolume
title MosaicToVolume
nornir-build %VOLUME% MosaicToVolume -InputTransform Grid -OutputTransform ChannelToVolume -Channels (?!Registered)
title Assemble
nornir-build %VOLUME% Assemble -Channels (?!Registered) -Filters Leveled -Downsample 32 -NoInterlace -Transform ChannelToVolume -ChannelPrefix Registered_
title MosaicReport
nornir-build %VOLUME% MosaicReport -PruneFilter Raw8 -ContrastFilter Raw8 -AssembleFilter Leveled -AssembleDownsample 32 -Output VolumeReport
title ExportImages
nornir-build %VOLUME% ExportImages -Channels Registered -Filters Leveled -Downsample 32 -Output %1\Registered

:end
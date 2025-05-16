:begin 
@echo off

SET INVESTIGATOR=%1

SET VOLUME= \\OpR-Marc-SYN2\Data\Volumes\%INVESTIGATOR%

SET SECTIONS=
IF not "%2" =="" (
	SET SECTIONS=-Sections %2
)

echo Volume    = %VOLUME%
echo Sections  = %SECTIONS%

@echo on

title CreateBlobFilter
nornir-build %VOLUME% CreateBlobFilter -Channels TEM -InputFilter Leveled -Levels 16,32,64 -OutputFilter Blob -Radius 9 -Median 7 -Max 3
title AlignSections
nornir-build %VOLUME% AlignSections -NumAdjacentSections 1 -Filters Blob -UseMasks -Downsample 32 -Channels TEM -Center 0018
title AssembleStosOverlays
nornir-build %VOLUME% AssembleStosOverlays -StosGroup StosBrute -Downsample 32 -StosMap PotentialRegistrationChain
title SelectBestRegistrationChain
nornir-build %VOLUME% SelectBestRegistrationChain -StosGroup StosBrute -Downsample 32 -InputStosMap PotentialRegistrationChain -OutputStosMap FinalStosMap
title RefineSectionAlignment
nornir-build %VOLUME% RefineSectionAlignment -InputGroup StosBrute -InputDownsample 32 -OutputGroup Grid -OutputDownsample 16 -Filter Leveled -MinUnmaskedCellArea 0.49 -MinAlignOverlap 0.25 -Iterations 5 -AngleRange 0 -CellArea 512 -Spacing 384
title AssembleStosOverlays
nornir-build %VOLUME% AssembleStosOverlays -StosGroup Grid -Downsample 16 -StosMap FinalStosMap
title RefineSectionAlignment
nornir-build %VOLUME% RefineSectionAlignment -InputGroup Grid -InputDownsample 16 -OutputGroup Grid -OutputDownsample 8 -Filter Leveled -CellArea 512 -Spacing 256 -MinUnmaskedCellArea 0.49 -MinAlignOverlap 0.25 -AngleRange 0 -Iterations 10
title SliceToVolume
nornir-build %VOLUME% SliceToVolume -Downsample 8 -InputGroup Grid -OutputGroup SliceToVolume
title ScaleVolumeTransforms
nornir-build %VOLUME% ScaleVolumeTransforms -InputGroup SliceToVolume -InputDownsample 8 -OutputDownsample 1
title CreateVikingXML
nornir-build %VOLUME% CreateVikingXML -OutputFile SliceToVolume -StosGroup SliceToVolume1 -StosMap SliceToVolume
title MosaicToVolume
nornir-build %VOLUME% MosaicToVolume -InputTransform Grid -OutputTransform ChannelToVolume -Channels TEM
title Assemble
nornir-build %VOLUME% Assemble -Channels (?!Registered) -Filters Leveled -Downsample 32 -NoInterlace -Transform ChannelToVolume -ChannelPrefix Registered_
title MosaicReport
nornir-build %VOLUME% MosaicReport -PruneFilter Raw8 -ContrastFilter Raw8 -AssembleFilter Leveled -AssembleDownsample 32 -Output VolumeReport
title ExportImages
nornir-build %VOLUME% ExportImages -Channels Registered -Filters Leveled -Downsample 32 -Output %VOLUME%\Registered
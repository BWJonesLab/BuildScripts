title AlignSections
nornir-build %1 AlignSections -NumAdjacentSections 1 -Filters Leveled -UseMasks -Downsample 32 -Channels TEM -Center 139716
title AssembleStosOverlays
REM nornir-build %1 AssembleStosOverlays -StosGroup StosBrute -Downsample 32 -StosMap PotentialRegistrationChain
title SelectBestRegistrationChain
nornir-build %1 SelectBestRegistrationChain -StosGroup StosBrute -Downsample 32 -InputStosMap PotentialRegistrationChain -OutputStosMap FinalStosMap
title RefineSectionAlignment
nornir-build %1 RefineSectionAlignment -InputGroup StosBrute -InputDownsample 32 -OutputGroup Grid -OutputDownsample 16 -Filter Leveled -MinUnmaskedCellArea 0.49 -MinAlignOverlap 0.25 -Iterations 5 
title AssembleStosOverlays
REM nornir-build %1 AssembleStosOverlays -StosGroup Grid -Downsample 16 -StosMap FinalStosMap
title RefineSectionAlignment
nornir-build %1 RefineSectionAlignment -InputGroup Grid -InputDownsample 16 -OutputGroup Grid -OutputDownsample 8 -Filter Leveled -CellArea 512 -Spacing 256 -MinUnmaskedCellArea 0.49 -MinAlignOverlap 0.25 -AngleRange 0 -Iterations 10
title SliceToVolume
nornir-build %1 SliceToVolume -Downsample 8 -InputGroup Grid -OutputGroup SliceToVolume
title ScaleVolumeTransforms
nornir-build %1 ScaleVolumeTransforms -InputGroup SliceToVolume -InputDownsample 8 -OutputDownsample 1
title CreateVikingXML
nornir-build %1 CreateVikingXML -OutputFile SliceToVolume -StosGroup SliceToVolume1 -StosMap SliceToVolume
title MosaicToVolume
nornir-build %1 MosaicToVolume -InputTransform Grid -OutputTransform ChannelToVolume -Channels TEM
title Assemble
nornir-build %1 Assemble -Channels (?!Registered) -Filters Leveled -Downsample 32 -NoInterlace -Transform ChannelToVolume -ChannelPrefix Registered_
title MosaicReport
nornir-build %1 MosaicReport -PruneFilter Raw8 -ContrastFilter Raw8 -AssembleFilter Leveled -AssembleDownsample 32 -Output VolumeReport
title ExportImages
nornir-build %1 ExportImages -Channels Registered -Filters Leveled -Downsample 32 -Output %1\Registered
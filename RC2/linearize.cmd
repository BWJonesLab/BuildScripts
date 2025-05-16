:begin
@echo off
SET VOLUME=%1
IF "%1"=="" ( SET VOLUME=\\storage2.connectomes.utah.edu\Data\Volumes\RPC3)
IF /i "%1" == "RPC3" ( SET VOLUME=\\storage2.connectomes.utah.edu\Data\Volumes\RPC3)
IF /i "%1" == "RC2" ( SET VOLUME=\\internal.connectomes.utah.edu\Data\Volumes\RC2)

SET INPUT_STOS=Grid
SET STOS_DS=16
SET STOV_NAME=LinearSliceToVolume

nornir-build %VOLUME% LinearizeVolume -InputGroup %INPUT_STOS% -InputDownsample %STOS_DS% -OutputGroup Linear -linear_factor 0.25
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
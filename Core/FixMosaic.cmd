:begin 
@echo off

SET INVESTIGATOR=%1

SET VOLUME= \\OpR-Marc-SYN1\Data\Volumes\%INVESTIGATOR%

SET SECTIONS=
IF not "%2" =="" (
	SET SECTIONS=-Sections %2
)

echo Volume    = %VOLUME%
echo Sections  = %SECTIONS%

@echo on

title Mosaic
nornir-build %VOLUME% Mosaic -InputFilter Leveled -RegistrationDownsample 4 -InputTransform Prune -OutputTransform Grid -Channels TEM -MinOverlap .01 %SECTIONS% -MeshSize 11 -MaxTranslateIterations 1 -RefineIterations 5 -ScaleWeightByFeatureScore -MinFeatureScore 0.35
title Assemble
nornir-build %VOLUME% Assemble -Channels TEM -Filters Leveled -Downsample 8,16,32 -NoInterlace -Transform Grid  %SECTIONS%
title Report
nornir-build %VOLUME% MosaicReport -PruneFilter Raw8 -ContrastFilter Raw8 -AssembleFilter Leveled -AssembleDownsample 16 -Output MosaicReport
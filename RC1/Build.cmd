:begin 
@echo off
SET VOLUME=%1 
IF "%1"=="" ( SET VOLUME=\\OpR-Marc-SYN2\Data\Volumes\RC3)
IF /i "%1"=="RC3" ( SET VOLUME=\\OpR-Marc-SYN2\Data\Volumes\RC3)
IF /i "%1"=="RC2" ( SET VOLUME=\\internal.connectomes.utah.edu\Data\Volumes\RC2)
IF /i "%1"=="RC3Build" ( 
 SET VOLUME=D:\Volumes\RC3
)

SET SECTIONS=
IF not "%2"=="" (
	SET SECTIONS=-Sections %2
)

echo Volume    = %VOLUME%
echo Sections  = %SECTIONS%

@echo on

title Prune
nornir-build %VOLUME% Prune -InputFilter Raw8 -Downsample 4 -Channels TEM -Threshold 2500.0 %SECTIONS%
title Histogram
nornir-build %VOLUME% Histogram -Filters Raw8 -InputTransform Prune -Downsample 4 -Channels TEM %SECTIONS%
title AdjustContrast 
nornir-build %VOLUME% AdjustContrast -InputFilter Raw8 -OutputFilter Leveled -InputTransform Prune -Channels TEM -Gamma 1.0 %SECTIONS%
title Mosaic
nornir-build %VOLUME% Mosaic -InputFilter Leveled -RegistrationDownsample 4 -InputTransform Prune -MinOverlap 0.02 -MeshSize 11 -CellArea 128 -RefineIterations 10 -OutputTransform Grid -Channels TEM %SECTIONS% 
title Assemble 
nornir-build %VOLUME% Assemble -Channels TEM -Filters Leveled -Downsample 8,16,32 -NoInterlace -Transform Grid %SECTIONS%
title MosaicReport
nornir-build %VOLUME% MosaicReport -PruneFilter Raw8 -ContrastFilter Raw8 -AssembleFilter Leveled -AssembleDownsample 16 -Output MosaicReport
title CreateVikingXML
nornir-build %VOLUME% CreateVikingXML -OutputFile Mosaic

:end
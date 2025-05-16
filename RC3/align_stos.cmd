:begin
@echo off 
IF "%1"=="" (
 SET VOLUME=\\OpR-Marc-SYN2\Data\Volumes\RC3 
)
IF /i "%1"=="RC3" ( 
  SET VOLUME=\\OpR-Marc-SYN2\Data\Volumes\RC3 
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

:end
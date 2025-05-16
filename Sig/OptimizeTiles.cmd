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

@title AssembleTiles %2
nornir-build %VOLUME% AssembleTiles -Channels TEM -Filters Leveled -Transform Grid -Shape 1024 %SECTIONS%
title CreateVikingXML
nornir-build %VOLUME% CreateVikingXML -OutputFile Mosaic
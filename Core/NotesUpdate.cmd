:begin  
@echo off

SET INVESTIGATOR=%1

SET VOLUME= \\OpR-Marc-SYN1\Data\Volumes\%INVESTIGATOR%

echo Volume    = %VOLUME%


@echo on 

@title CreateVikingXML
nornir-build %VOLUME% CreateVikingXML -OutputFile Mosaic
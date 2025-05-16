:begin  
@echo off

SET VOLUME=%1 
IF "%1"=="" ( SET VOLUME=\\OpR-Marc-RC2\Data\Volumes\RC2)
IF /i "%1" == "RC2" ( 
 SET VOLUME=\\OpR-Marc-RC2\Data\Volumes\RC2
)

SET SECTIONS=
IF not "%2" =="" (
	SET SECTIONS=-Sections %2
)
@echo on 

@title AssembleTiles %2
nornir-build %VOLUME% AssembleTiles -Channels TEM -Filters Leveled -Transform Grid -Shape 512 %SECTIONS%
@title CreateVikingXML %2
nornir-build %VOLUME% CreateVikingXML -OutputFile SliceToVolume -StosGroup SliceToVolume1 -StosMap SliceToVolume
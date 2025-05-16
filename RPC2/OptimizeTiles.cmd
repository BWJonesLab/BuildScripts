:begin  
@echo off

SET VOLUME=%1 
IF "%1"=="" ( SET VOLUME=\\OpR-Marc-SYN2\Data\Volumes\RPC2)
IF /i "%1" == "RPC2" ( 
 SET VOLUME=\\OpR-Marc-SYN2\Data\Volumes\RPC2
)


SET SECTIONS=
IF not "%2" =="" (
	SET SECTIONS=-Sections %2
)
@echo on 

@title AssembleTiles %2
nornir-build %VOLUME% AssembleTiles -Channels TEM -Filters Leveled -Transform Grid -Shape 1024 %SECTIONS%
@title CreateVikingXML %2
nornir-build %VOLUME% CreateVikingXML -OutputFile Mosaic
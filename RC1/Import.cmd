:begin  
@echo off

SET VOLUME=%1 
IF "%1"=="" ( SET VOLUME=\\storage2.connectomes.utah.edu\Data\Volumes\RC1_Reimport )
IF /i "%1"=="RC1" ( 
 SET VOLUME=\\storage2.connectomes.utah.edu\Data\Volumes\RC1_Reimport
)
IF /i "%1"=="RC1Build" ( 
 SET VOLUME=D:\Volumes\RC1
)
 
SET IMPORTDIR=%2
IF "%2"=="" ( SET IMPORTDIR=\\storage3.connectomes.utah.edu\Data\RawData\RC1\RC1_Reimport )

SET SECTIONS=
IF not "%3"=="" (
	SET SECTIONS=-Sections %3
)
title Import %VOLUME% %SECTION%
echo Volume    = %VOLUME%
echo ImportDir = %IMPORTDIR%
echo Sections  = %SECTIONS%

@echo on
nornir-build %VOLUME% ImportMRC %IMPORTDIR% -Min 0.004 -Max 0.995 -CameraBpp 14 %SECTIONS% 
:end


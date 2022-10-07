:begin  
@echo off

SET VOLUME=%1 
IF "%1"=="" ( SET VOLUME=\\OpR-Marc-SYN2\Data\Volumes\RPC3)
IF /i "%1"=="RPC3" ( 
 SET VOLUME=\\OpR-Marc-SYN2\Data\Volumes\RPC3
)
IF /i "%1"=="RPC3Build" ( 
 SET VOLUME=D:\Volumes\RPC3
)
 
SET IMPORTDIR=%2
IF "%2"=="" ( SET IMPORTDIR=\\OpR-Marc-SYN3\Data\RawData\RPC3 )
IF /i "%2"=="DROPBOX" ( SET IMPORTDIR=\\OpR-Marc-RC2\Data\Dropbox\TemXCopy\RPC3 )
IF /i "%2"=="RAWDATA" ( SET IMPORTDIR=\\OpR-Marc-SYN3\Data\RawData\RPC3 )

SET SECTIONS=
IF not "%3"=="" (
	SET SECTIONS=-Sections %3
)
title Import %VOLUME% %SECTION%
echo Volume    = %VOLUME%
echo ImportDir = %IMPORTDIR%
echo Sections  = %SECTIONS%

@echo on
nornir-build %VOLUME% ImportIDoc %IMPORTDIR% -Min 0.004 -Max 0.99 %SECTIONS%
:end


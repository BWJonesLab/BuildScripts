:begin  
@echo off
title Import %1

SET INVESTIGATOR=%1
SET DROPBOX=\\OpR-Marc-SYN4\DROPBOX\TEMXCopy

SET VOLUME= \\OpR-Marc-SYN1\Data\Volumes\%INVESTIGATOR%

SET IMPORTDIR=%2
IF /i "%2" == "" ( SET IMPORTDIR=%DROPBOX%\%INVESTIGATOR% )

SET SECTIONS=
IF not "%3" =="" (
	SET SECTIONS=-Sections %3
)

echo Volume    = %VOLUME%
echo ImportDir = %IMPORTDIR%
echo Sections  = %3

@echo on
nornir-build %VOLUME% ImportIDoc %IMPORTDIR% -Min 0.004 -Max 0.996 %SECTIONS%
:end
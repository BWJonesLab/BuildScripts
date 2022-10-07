@echo off
set YYYYMMDD=%DATE:~10,4%%DATE:~4,2%%DATE:~7,2%
set HHMM=%time:~0,2%%time:~3,2%

SET SOURCE=%1 
IF "%1"=="" ( SET SOURCE="\\OpR-Marc-RC2\DROPBOX\TEMXCopy\RPC3")
IF /i "%1" == "RPC3" ( 
 SET SOURCE="\\OpR-Marc-RC2\DROPBOX\TEMXCopy\RPC3"
)
 
SET DESTINATION=%2
IF "%2" == "" ( SET DESTINATION=\\OpR-Marc-Syn3\Data\RawData\RPC3 ) 
IF /i "%2" == "RAWDATA" ( SET DESTINATION=\\OpR-Marc-SYN3\Data\RawData\RPC3 )
@echo on
robocopy %SOURCE% %DESTINATION% /MOVE /J /E /XX /XN /XO /R:3 /W:1 /MT:8 /COPY:DATSO /DCOPY:DAT /NP /XF ContrastOverrides.txt /LOG:Logs\%YYYYMMDD%_%HHMM%_Robocopy.txt
@echo off
set YYYYMMDD=%DATE:~10,4%%DATE:~4,2%%DATE:~7,2%
set HHMM=%time:~0,2%%time:~3,2%

SET INVESTIGATOR=%1

SET SOURCE=%2 
IF "%2"=="" ( SET SOURCE="\\OpR-Marc-RC2\DROPBOX\TEMXCopy\%INVESTIGATOR%")
 
SET DESTINATION=%3
IF "%3" == "" ( SET DESTINATION=\\OpR-Marc-Syn3\Data\RawData\Core_Captures\%INVESTIGATOR% ) 

@echo on
robocopy %SOURCE% %DESTINATION% /MOVE /J /E /XX /XN /XO /R:3 /W:1 /MT:8 /COPY:DATSO /DCOPY:DAT /LOG:Logs\%YYYYMMDD%_%HHMM%_Robocopy.txt
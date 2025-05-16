
set YYYYMMDD=%DATE:~10,4%%DATE:~4,2%%DATE:~7,2%
set HHMM=%time:~0,2%%time:~3,2%

SET SECTION=%1

SET SOURCE=%2 
IF "%2"=="" ( SET SOURCE="\\OpR-Marc-RC2\DROPBOX\TEMXCopy\RPC3\%SECTION%")

SET DESTINATION=%3
IF "%3" == "" ( SET DESTINATION="\\OpR-Marc-Syn3\Data\RawData\RPC3\%SECTION%" ) 

@echo on
robocopy %SOURCE% %DESTINATION% /MOVE /J /E /XX /XN /XO /R:3 /W:1 /MT:8 /COPY:DATSO /DCOPY:DAT /NP /XF ContrastOverrides.txt /LOG:Logs\%YYYYMMDD%_%HHMM%_Robocopy.txt
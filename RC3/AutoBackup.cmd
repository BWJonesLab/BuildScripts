set YYYYMMDD=%DATE:~10,4%%DATE:~4,2%%DATE:~7,2%
set HHMM=%time:~0,2%%time:~3,2%
set ECLIPSE=1
RobocopyDropboxToRawData.cmd %1 %2  >  Logs\%YYYYMMDD%_%HHMM%_Backup.txt
echo "Import done!"
exit
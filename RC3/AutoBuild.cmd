set YYYYMMDD=%DATE:~10,4%%DATE:~4,2%%DATE:~7,2%
set HHMM=%time:~0,2%%time:~3,2%
set ECLIPSE=1
title Build RC3 Mosaics
Build %1 > Logs\%YYYYMMDD%_%HHMM%_Build.txt
echo "Build Done!"
exit
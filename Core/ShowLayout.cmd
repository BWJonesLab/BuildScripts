:begin 
@echo off

SET INVESTIGATOR=%1

SET VOLUME= \\OpR-Marc-SYN1\Data\Volumes\%INVESTIGATOR%\TEM

SET SECTION=%2

echo Volume    = %VOLUME%
echo Sections  = %SECTION%

@echo on

nornir-show-mosaic-layout.exe -i %VOLUME%\%SECTION%\TEM\Translated_Prune_Max0.5.mosaic -o translated_layout.svg -t Raw8\TilePyramid\004
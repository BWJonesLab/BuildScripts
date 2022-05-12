:begin

@echo off

echo.
echo.
echo **********************************************************
echo Merge sections into a volume
echo use: merge [Volume] [Section] -Save
echo.
echo    example: merge RC3 0453 -Save
echo            The above example merges section 453 into RC3
echo. 
echo    Volume  - One entry from the list of supported volumes:
echo			 RC3
echo.
echo    Section - Encouraged, a section's directory name, of
echo              the section to merge.  If not specied all 
echo              sections are copied!
echo. 
echo    -Save   - Optional, if not present a dry run of the 
echo              copy is performed indicating which files will
echo              be moved.
echo.    
echo    -SkipMeta -Optional, if present the meta-data portion is
echo              not run or saved.  RecoverLinks will need to be 
echo              run at a later time to add moved sections to 
echo              volume.
echo **********************************************************
echo.

SET DESTINATION=%1  
IF /i "%1" == "RC3" ( 
 SET DESTINATION=\\OpR-Marc-SYN2\Data\Volumes\RC3\TEM\
 SET SOURCE=D:\Volumes\RC3\TEM\
) ELSE (
 echo Unknown volume %1
 goto end
) 

IF "%2" == "" (SET SECTION=) ELSE (SET SECTION=%2)
SET SAFERECOVERLINKS=
SET SAFEROBOCOPY=/L
SET SKIPRECOVERLINKS=N


if /i "%2"=="-SAVE"  ( 
	SET SAFEROBOCOPY=
	SET SAFERECOVERLINKS=-save
)

if /i "%3"=="-SAVE"  (
	SET SAFEROBOCOPY=
	SET SAFERECOVERLINKS=-save	
)

if /i "%4"=="-SAVE"  (
	SET SAFEROBOCOPY=
	SET SAFERECOVERLINKS=-save	
)

if /i "%2"=="-SKIPMETA"  (  
	SET SKIPRECOVERLINKS=Y
)

if /i "%3"=="-SKIPMETA"  (  
	SET SKIPRECOVERLINKS=Y
)

if /i "%4"=="-SKIPMETA"  (  
	SET SKIPRECOVERLINKS=Y
)

if /i "%SAFERECOVERLINKS%" == "" (
	echo **************************************************
	echo This is a practice run to show what would happen.
	echo Pass SAVE as final argument to actually run merge.
	echo **************************************************
) ELSE (
	echo **************************************************
	echo Save option set. Performing merge!
	echo **************************************************
)

echo Section     = %SECTION%
echo SOURCE      = %SOURCE%
echo DESTINATION = %DESTINATION%

title Merge %SOURCE%%SECTION%\ -> %DESTINATION%%SECTION%\

@echo on
robocopy %SOURCE%%SECTION%\ %DESTINATION%%SECTION%\ /MOVE /J /E /XX /XN /XO /R:3 /W:1 /MT:16 /NFL /COPY:DATSO /DCOPY:DAT %SAFEROBOCOPY% /LOG:Robocopy_%SECTION%.log /tee
@echo off

@if /i "%SKIPRECOVERLINKS%" == "N" ( nornir-build %DESTINATION% RecoverLinks %SAFERECOVERLINKS% )

:end
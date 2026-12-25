@echo off

@REM Create a Timestamp.
SET HOUR=%TIME:~0,2%
SET TIMESTAMP=%DATE:~0,4%-%DATE:~5,2%-%DATE:~8,2%_%HOUR: =0%.%TIME:~3,2%.%TIME:~6,2%

@REM Set Paths.
SET GIT="D:\Program Files (x86)\MinGit\cmd\git.exe"
SET ZIP="D:\Program Files\7-Zip\7z.exe"

@REM Set TWINSTAR.MOP Paths.
SET TWINSTAR.MOP="C:\Program Files (x86)\TwinStar\World of Warcraft MoP"
SET TWINSTAR.MOP_INTERFACE="Interface"
SET TWINSTAR.MOP_WTF="WTF"
SET TWINSTAR.MOP_ACCOUNT_SAM1AMOS="SAM1AMOS"
SET TWINSTAR.MOP_ACCOUNT_SAMAMOS="SAMAMOS"
SET TWINSTAR.MOP_FILE=Z:\backup\twinstar.mop\twinstar.mop.%TIMESTAMP%.7z

@REM Push into the TWINSTAR.MOP folder.
pushd %TWINSTAR.MOP%

@REM Delete all .bak files.
del /s /q *.bak

@REM Add the modified .gitignore file.
%GIT% add .gitignore

@REM Add all the modified .bat files.
%GIT% add *.bat

@REM Add the modified Config.wtf file.
%GIT% add %TWINSTAR.MOP_WTF%\Config.wtf

@REM Add the modified files from TWINSTAR.MOP_WTF\Account\TWINSTAR.MOP_ACCOUNT_SAM1AMOS
%GIT% add %TWINSTAR.MOP_WTF%\Account\\%TWINSTAR.MOP_ACCOUNT_SAM1AMOS%

@REM Add the modified files from TWINSTAR.MOP_WTF\Account\TWINSTAR.MOP_ACCOUNT_SAMAMOS
%GIT% add %TWINSTAR.MOP_WTF%\Account\\%TWINSTAR.MOP_ACCOUNT_SAMAMOS%

@REM Commit the updates including the timestamp in the message.
%GIT% commit -m "TWINSTAR.MOP Backup: %TIMESTAMP%"

@REM Push the updates to the remote repository.
%GIT% push

@REM Compress the Interface and WTF folders excluding the .sync folders.
@REM %ZIP% a %TWINSTAR.MOP_FILE% ^
@REM   %TWINSTAR.MOP_INTERFACE% ^
@REM     -x!%TWINSTAR.MOP_INTERFACE%\.sync% ^
@REM   %TWINSTAR.MOP_WTF%\Account\%TWINSTAR.MOP_ACCOUNT_SAM1AMOS% ^
@REM     -x!%TWINSTAR.MOP_WTF%\Account\%TWINSTAR.MOP_ACCOUNT_SAM1AMOS%\.sync ^
@REM   %TWINSTAR.MOP_WTF%\Account\%TWINSTAR.MOP_ACCOUNT_SAMAMOS% ^
@REM     -x!%TWINSTAR.MOP_WTF%\Account\%TWINSTAR.MOP_ACCOUNT_SAMAMOS%\.sync

@REM Pop out of the TWINSTAR.MOP folder.
popd

@REM Wait for key press.
PAUSE

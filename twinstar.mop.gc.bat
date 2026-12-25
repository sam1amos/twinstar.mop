@echo off

@REM Set Paths.
SET GIT="D:\Program Files (x86)\MinGit\cmd\git.exe"
SET TWINSTAR.MOP="C:\Program Files (x86)\TwinStar\World of Warcraft MoP"

@REM Push into the TWINSTAR.MOP folder.
pushd %TWINSTAR.MOP%

@REM Remove extra folders
rmdir /s /q .git\logs\

@REM Perform Garbage Collection.
%GIT% gc --aggressive --prune=now

@REM Push the updates to the remote repository.
%GIT% push origin --force --all
%GIT% push origin --force --tags

@REM Pop out of the TWINSTAR.MOP folder.
popd

@REM Wait for key press.
PAUSE

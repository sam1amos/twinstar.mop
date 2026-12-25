@echo off

@REM Set Paths.
SET GIT="D:\Program Files (x86)\MinGit\cmd\git.exe"
SET TWINSTAR.MOP="C:\Program Files (x86)\TwinStar\World of Warcraft MoP"

@REM Push into the TWINSTAR.MOP folder.
pushd %TWINSTAR.MOP%

@REM Pull the updates from the remote repository.
%GIT% pull

@REM Pop out of the TWINSTAR.MOP folder.
popd

@REM Wait for key press.
PAUSE

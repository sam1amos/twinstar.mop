@echo off

@REM Set Paths.
SET TWINSTAR.MOP="C:\Program Files (x86)\TwinStar\World of Warcraft MoP"

@REM Push into the TWINSTAR.MOP folder.
pushd %TWINSTAR.MOP%

@REM Delete all .bak files.
del /s /q *.bak

@REM Pop out of the TWINSTAR.MOP folder.
popd

@REM Wait for key press.
PAUSE

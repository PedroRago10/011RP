@echo off
cd /d "%~dp0"

if exist "C:\FXServer\artifact\FXServer.exe" (
    "C:\FXServer\artifact\FXServer.exe" +set gamename gta5 +set onesync_enableInfinity 1 +set onesync_population true +exec config.cfg
) else (
    artifacts\FXServer.exe +set gamename gta5 +set onesync_enableInfinity 1 +set onesync_population true +exec config.cfg
)

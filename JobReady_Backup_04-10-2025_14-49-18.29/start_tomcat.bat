@echo off
setlocal

set TOMCAT_HOME=C:\apache-tomcat-9.0.109

if not exist "%TOMCAT_HOME%\bin\startup.bat" (
    echo Error: Tomcat not found at %TOMCAT_HOME%
    echo Please install Tomcat or update the path in this script
    pause
    exit /b 1
)

echo Starting Tomcat from %TOMCAT_HOME%
cd /d %TOMCAT_HOME%\bin
call startup.bat

endlocal

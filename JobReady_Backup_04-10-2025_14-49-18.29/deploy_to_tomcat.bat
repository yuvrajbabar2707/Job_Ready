@echo off
setlocal enabledelayedexpansion

:: Configuration
set TOMCAT_HOME=C:\apache-tomcat-9.0.109
set PROJECT_NAME=Jobready
set WAR_FILE=target\%PROJECT_NAME%.war

:: Check if Maven is installed
where mvn >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Maven is not installed or not in PATH
    echo Please install Maven from https://maven.apache.org/download.cgi
    pause
    exit /b 1
)

:: Build the project
echo Building %PROJECT_NAME%...
call mvn clean package

if %ERRORLEVEL% NEQ 0 (
    echo Build failed. Check the errors above.
    pause
    exit /b 1
)

:: Check if Tomcat exists
if not exist "%TOMCAT_HOME%" (
    echo Tomcat not found at %TOMCAT_HOME%
    echo Please install Tomcat or update the path in this script
    pause
    exit /b 1
)

:: Stop Tomcat if running
call "%TOMCAT_HOME%\bin\shutdown.bat" >nul 2>&1

:: Deploy WAR file
echo Deploying to Tomcat...
if exist "%TOMCAT_HOME%\webapps\%PROJECT_NAME%.war" (
    del /F /Q "%TOMCAT_HOME%\webapps\%PROJECT_NAME%.war"
    rmdir /S /Q "%TOMCAT_HOME%\webapps\%PROJECT_NAME%"
)

copy /Y "%WAR_FILE%" "%TOMCAT_HOME%\webapps\"

:: Start Tomcat
start "" "%TOMCAT_HOME%\bin\startup.bat"

echo.
echo Deployment complete!
echo Access your application at: http://localhost:8080/%PROJECT_NAME%/
echo.
pause

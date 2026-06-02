@echo off
cls
echo.
echo ╔════════════════════════════════════════════════════════╗
echo ║          JOBREADY - DEPLOY TO TOMCAT                  ║
echo ╚════════════════════════════════════════════════════════╝
echo.

set TOMCAT_HOME=C:\apache-tomcat-9.0.109
set PROJECT_DIR=%~dp0
set WEBAPP_NAME=Jobready

echo 📦 Preparing deployment...
echo.

REM Stop Tomcat if running
echo Stopping Tomcat (if running)...
call "%TOMCAT_HOME%\bin\shutdown.bat" 2>nul
timeout /t 3 /nobreak >nul

REM Clean old deployment
echo Cleaning old deployment...
if exist "%TOMCAT_HOME%\webapps\%WEBAPP_NAME%" (
    rmdir /s /q "%TOMCAT_HOME%\webapps\%WEBAPP_NAME%"
)
if exist "%TOMCAT_HOME%\webapps\%WEBAPP_NAME%.war" (
    del /q "%TOMCAT_HOME%\webapps\%WEBAPP_NAME%.war"
)

REM Copy application to Tomcat webapps
echo Deploying application...
xcopy /E /I /Y "%PROJECT_DIR%src\main\webapp" "%TOMCAT_HOME%\webapps\%WEBAPP_NAME%"

REM Copy compiled classes
echo Copying compiled classes...
if exist "%PROJECT_DIR%build\classes" (
    xcopy /E /I /Y "%PROJECT_DIR%build\classes" "%TOMCAT_HOME%\webapps\%WEBAPP_NAME%\WEB-INF\classes"
)

echo.
echo ✅ Deployment complete!
echo.
echo 🚀 Starting Tomcat server...
echo.

REM Start Tomcat
start "Tomcat Server" "%TOMCAT_HOME%\bin\catalina.bat" run

REM Wait for server to start
echo Waiting for server to start...
timeout /t 10 /nobreak >nul

echo.
echo ═══════════════════════════════════════════════════════
echo   YOUR JOBREADY PORTAL IS NOW RUNNING! 🎉
echo ═══════════════════════════════════════════════════════
echo.
echo 🌐 Access your application at:
echo    http://localhost:8080/Jobready/
echo.
echo 📄 Available pages:
echo    • Home:      http://localhost:8080/Jobready/index.jsp
echo    • Jobs:      http://localhost:8080/Jobready/jobs.jsp
echo    • Post Job:  http://localhost:8080/Jobready/addjob.jsp
echo    • Admin:     http://localhost:8080/Jobready/admin.jsp
echo    • About:     http://localhost:8080/Jobready/about.jsp
echo    • Contact:   http://localhost:8080/Jobready/contact.jsp
echo    • Profile:   http://localhost:8080/Jobready/profile.jsp
echo    • Companies: http://localhost:8080/Jobready/companies.jsp
echo    • FAQ:       http://localhost:8080/Jobready/faq.jsp
echo.
echo Opening browser...
start http://localhost:8080/Jobready/index.jsp

echo.
echo ⚠️  To stop the server, close the Tomcat console window
echo    or run: %TOMCAT_HOME%\bin\shutdown.bat
echo.
pause

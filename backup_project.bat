@echo off
echo Creating backup of JobReady project...

set BACKUP_DIR=JobReady_Backup_%date:/=-%_%time::=-%
set BACKUP_DIR=%BACKUP_DIR: =0%
set BACKUP_DIR=%BACKUP_DIR: =0%

mkdir "%BACKUP_DIR%"

xcopy /E /I /Y "src" "%BACKUP_DIR%\src"
xcopy /I /Y "pom.xml" "%BACKUP_DIR%"
xcopy /I /Y "*.bat" "%BACKUP_DIR%"
xcopy /I /Y "*.md" "%BACKUP_DIR%"

:: Create README file
echo # JobReady Project Backup > "%BACKUP_DIR%\README.txt"
echo Backup created on %date% %time% >> "%BACKUP_DIR%\README.txt"
echo. >> "%BACKUP_DIR%\README.txt"
echo To run this project: >> "%BACKUP_DIR%\README.txt"
echo 1. Install Java 8 or 11 >> "%BACKUP_DIR%\README.txt"
echo 2. Install Apache Tomcat 9.x >> "%BACKUP_DIR%\README.txt"
echo 3. Copy the contents to Tomcat's webapps/Jobready/ folder >> "%BACKUP_DIR%\README.txt"
echo 4. Start Tomcat using bin/startup.bat >> "%BACKUP_DIR%\README.txt"
echo 5. Open http://localhost:8080/Jobready/ in your browser >> "%BACKUP_DIR%\README.txt"

echo.
echo Backup created in: %cd%\%BACKUP_DIR%
echo.
echo To restore:
echo 1. Copy the contents to a new folder
echo 2. Import as Maven project in your IDE
echo 3. Configure Tomcat server
echo 4. Run on server

pause

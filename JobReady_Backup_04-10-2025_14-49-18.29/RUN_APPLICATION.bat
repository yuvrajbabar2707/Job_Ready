@echo off
echo ========================================
echo   Job Portal - Quick Start Guide
echo ========================================
echo.
echo Your application is READY to run!
echo.
echo STEPS TO RUN:
echo.
echo 1. Open Eclipse IDE
echo 2. Right-click on 'Jobready' project
echo 3. Select: Run As ^> Run on Server
echo 4. Choose: Tomcat v9.0
echo 5. Click Finish
echo.
echo Your application will open at:
echo http://localhost:8080/Jobready/
echo.
echo ========================================
echo   Database Status Check
echo ========================================
echo.

mysql -u root -pDivya@2004 -e "USE jobportal; SELECT 'Database: OK' as Status; SELECT COUNT(*) as Total_Jobs FROM jobs; SELECT COUNT(*) as Total_Users FROM users; SELECT COUNT(*) as Total_Applications FROM applications;" 2>nul

if %ERRORLEVEL% EQU 0 (
    echo.
    echo Database is connected and ready!
) else (
    echo ERROR: Cannot connect to database
    echo Please check MySQL is running
)

echo.
echo ========================================
echo Press any key to open Eclipse workspace...
pause >nul

explorer "c:\Users\divya\eclipse-workspace\Jobready"

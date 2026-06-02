@echo off
echo ╔════════════════════════════════════════════════════════╗
echo ║          JOBREADY - PROJECT LAUNCHER                  ║
echo ╚════════════════════════════════════════════════════════╝
echo.
echo Opening VS Code with your project...
echo.

REM Open VS Code with the project
code "C:\Users\divya\eclipse-workspace\Jobready"

echo.
echo ═══════════════════════════════════════════════════════
echo   NEXT STEPS IN VS CODE:
echo ═══════════════════════════════════════════════════════
echo.
echo 1. Install Extensions (if not installed):
echo    • Press Ctrl+Shift+X
echo    • Install: Extension Pack for Java
echo    • Install: Tomcat for Java
echo.
echo 2. Add Tomcat Server:
echo    • Press F1
echo    • Type: Tomcat: Add Tomcat Server
echo    • Select your Tomcat installation folder
echo.
echo 3. Run Project:
echo    • Right-click 'Jobready' folder
echo    • Select 'Run on Tomcat Server'
echo.
echo Your app will open at: http://localhost:8080/Jobready/
echo.
echo ═══════════════════════════════════════════════════════
echo.
pause

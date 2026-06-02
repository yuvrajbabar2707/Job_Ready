@echo off
echo Starting JobReady in VS Code...

REM Check if VS Code is installed
where code >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo VS Code is not in your PATH. Please install VS Code first.
    pause
    exit /b
)

REM Open project in VS Code
start code "c:\Users\divya\eclipse-workspace\Jobready"

echo.
echo 1. Please install these VS Code extensions:
echo    - Extension Pack for Java (by Microsoft)
echo    - Tomcat for Java (by Summer Sun)
echo    - Live Server (by Ritwick Dey)
echo.
echo 2. After installing, right-click on index.jsp and select "Open with Live Server"
echo    (This will show a basic preview without server features)
echo.
echo 3. For full JSP support, use the Tomcat extension:
echo    - Click the Tomcat icon in the sidebar
    - Add your Tomcat server
    - Right-click your project -> Run on Tomcat Server
echo.
pause

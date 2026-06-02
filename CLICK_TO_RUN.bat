@echo off
cls
echo.
echo ╔════════════════════════════════════════════════════════╗
echo ║          JOBREADY - ONE-CLICK LAUNCHER                ║
echo ╚════════════════════════════════════════════════════════╝
echo.
echo Opening your JobReady Portal in browser...
echo.

cd /d "%~dp0"

REM Open all pages in browser
start "" "src\main\webapp\index.jsp"
timeout /t 1 /nobreak >nul
start "" "src\main\webapp\jobs.jsp"
timeout /t 1 /nobreak >nul
start "" "src\main\webapp\addjob.jsp"
timeout /t 1 /nobreak >nul
start "" "src\main\webapp\admin.jsp"
timeout /t 1 /nobreak >nul
start "" "src\main\webapp\about.jsp"
timeout /t 1 /nobreak >nul
start "" "src\main\webapp\contact.jsp"
timeout /t 1 /nobreak >nul
start "" "src\main\webapp\profile.jsp"
timeout /t 1 /nobreak >nul
start "" "src\main\webapp\companies.jsp"
timeout /t 1 /nobreak >nul
start "" "src\main\webapp\faq.jsp"

echo.
echo ✅ ALL PAGES OPENED IN YOUR BROWSER!
echo.
echo Check your browser - you should see 9 tabs with:
echo   • Home Page (Purple gradient hero)
echo   • Browse Jobs (Modern job cards)
echo   • Post Job (Beautiful form)
echo   • Admin Dashboard (Statistics)
echo   • About Us (Company info)
echo   • Contact (Contact form)
echo   • Profile (User profile)
echo   • Companies (Top employers)
echo   • FAQ (Questions)
echo.
echo ═══════════════════════════════════════════════════════
echo   YOUR JOBREADY PORTAL IS NOW RUNNING! 🎉
echo ═══════════════════════════════════════════════════════
echo.
pause

# JobReady - Instant Web Server
# This opens your project in the browser immediately

Write-Host "╔════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║          JOBREADY - INSTANT PREVIEW                   ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

$webappPath = Join-Path $PSScriptRoot "src\main\webapp"
$indexPath = Join-Path $webappPath "index.jsp"

Write-Host "📂 Project Location: $webappPath" -ForegroundColor Yellow
Write-Host ""
Write-Host "Opening your JobReady Portal..." -ForegroundColor Green
Write-Host ""

# Open all pages in browser tabs
Write-Host "🌐 Opening pages in your browser..." -ForegroundColor Cyan
Write-Host ""

Start-Process "file:///$($indexPath.Replace('\', '/'))"
Start-Sleep -Seconds 1
Start-Process "file:///$((Join-Path $webappPath "jobs.jsp").Replace('\', '/'))"
Start-Sleep -Seconds 1
Start-Process "file:///$((Join-Path $webappPath "about.jsp").Replace('\', '/'))"
Start-Sleep -Seconds 1
Start-Process "file:///$((Join-Path $webappPath "companies.jsp").Replace('\', '/'))"

Write-Host "✅ Pages opened in browser!" -ForegroundColor Green
Write-Host ""
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Yellow
Write-Host "  YOUR PAGES:" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Yellow
Write-Host ""
Write-Host "✓ Home Page (index.jsp)" -ForegroundColor White
Write-Host "✓ Browse Jobs (jobs.jsp)" -ForegroundColor White
Write-Host "✓ About Us (about.jsp)" -ForegroundColor White
Write-Host "✓ Companies (companies.jsp)" -ForegroundColor White
Write-Host ""
Write-Host "⚠️  NOTE: Database features won't work without Tomcat" -ForegroundColor Red
Write-Host "   But you can see all the beautiful UI and design!" -ForegroundColor Yellow
Write-Host ""
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host "  To see FULL functionality with database:" -ForegroundColor Magenta
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host ""
Write-Host "Use VS Code with Tomcat extension (see README_VSCODE.md)" -ForegroundColor White
Write-Host ""

Read-Host "Press Enter to exit"

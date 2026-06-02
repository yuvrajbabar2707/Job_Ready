@echo off
echo Checking Java installation...
java -version
echo.
echo Checking Tomcat status...
netstat -ano | findstr 8080
echo.
echo If you see a line with LISTENING, Tomcat is running on port 8080
echo.
echo Try accessing these URLs in your browser:
echo http://localhost:8080/Jobready/test.jsp
echo http://localhost:8080/Jobready/
echo.
pause

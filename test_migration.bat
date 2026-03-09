@echo off
setlocal
echo Authenticating...
for /f "tokens=*" %%a in ('curl -s -X POST http://localhost:8080/api/auth/signin -H "Content-Type: application/json" -d "{\"username\":\"admin\",\"password\":\"admin123\"}"') do set JWT_RESP=%%a

:: Extract token using simple string manipulation (assuming {"token":"xyz",...})
set JWT=%JWT_RESP:*:"token":"=%
for /f "tokens=1 delims=^"" %%a in ("%JWT%") do set TOKEN=%%a

echo Token obtained: %TOKEN:~0,15%...

echo Uploading file...
curl -v -X POST "http://localhost:8080/api/admin/migration/upload-excel" -H "Authorization: Bearer %TOKEN%" -F "file=@St. james Convent School Student details.xlsx"

echo.
echo Done!

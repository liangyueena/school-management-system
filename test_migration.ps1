$ErrorActionPreference = "Stop"

Write-Host "Authenticating..."
$loginBody = @{
    username = "admin"
    password = "admin123"
} | ConvertTo-Json

$loginResponse = Invoke-RestMethod -Uri "http://localhost:8080/api/auth/signin" -Method Post -Body $loginBody -ContentType "application/json"
$token = $loginResponse.token
Write-Host "Token obtained: $($token.Substring(0,15))..."

Write-Host "Uploading file..."
$filePath = "d:\misc\Java\Student Management System\St. james Convent School Student details.xlsx"

$headers = @{
    "Authorization" = "Bearer $token"
}

# In PowerShell 6.1+, we can use -Form for multipart/form-data. 
# For PowerShell 5.1, we rely on curl or external utilities. But to be safe, I will invoke curl natively!

$curlCmd = "curl -v -X POST http://localhost:8080/api/admin/migration/upload-excel -H `"Authorization: Bearer $token`" -F `"file=@St. james Convent School Student details.xlsx`""
Invoke-Expression $curlCmd

Write-Host "`nDone!"

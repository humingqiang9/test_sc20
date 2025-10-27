# 获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    HomeDirectory = $env:USERPROFILE
    CurrentDateTime = Get-Date
    PowerShellVersion = $PSVersionTable.PSVersion.ToString()
}

# 将用户信息转换为可读格式
$userInfoString = @"
Current User Information:
========================
Username: $($currentUserInfo.UserName)
Domain: $($currentUserInfo.UserDomain)
Computer Name: $($currentUserInfo.ComputerName)
Home Directory: $($currentUserInfo.HomeDirectory)
Current Date/Time: $($currentUserInfo.CurrentDateTime)
PowerShell Version: $($currentUserInfo.PowerShellVersion)
"@

# 生成随机文件名
$randomFileName = "user_info_" + (Get-Random -Maximum 10000) + ".ps1"

# 保存用户信息到随机命名的.ps1文件
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information has been saved to: $randomFileName"
Write-Host $userInfoString
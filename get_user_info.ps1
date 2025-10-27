# PowerShell脚本获取当前用户信息
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "当前用户信息:"
Write-Host "用户名: $($currentUser.Name)"
Write-Host "用户类型: $($currentUser.UserType)"
Write-Host "是否为管理员: $($userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"

# 获取更多用户详细信息
$userDetails = @{
    Name = $currentUser.Name
    UserType = $currentUser.UserType
    IsAdmin = $userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)
    AuthenticationType = $currentUser.AuthenticationType
    IsAuthenticated = $currentUser.IsAuthenticated
}

# 显示用户详细信息
$userDetails
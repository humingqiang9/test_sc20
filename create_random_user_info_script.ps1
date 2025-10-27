# 生成随机文件名的函数
function Generate-RandomFileName {
    $chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    $randomName = -join ((1..10) | ForEach-Object { $chars[(Get-Random -Maximum $chars.Length)] })
    return "user_info_$randomName.ps1"
}

# 获取当前用户信息的脚本内容
$userInfoScript = @'
# 获取当前用户信息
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
'@

# 生成随机文件名
$randomFileName = Generate-RandomFileName
$filePath = Join-Path $PSScriptRoot $randomFileName

# 将脚本内容写入随机命名的文件
Set-Content -Path $filePath -Value $userInfoScript

Write-Host "已创建用户信息脚本: $filePath"
Write-Host "脚本内容已保存到随机命名的.ps1文件中"
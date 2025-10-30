# PowerShell脚本：获取当前用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
Write-Host "=========================" -ForegroundColor Green

# 获取当前用户名
$username = $env:USERNAME
Write-Host "用户名: $username"

# 获取当前用户域
$domain = $env:USERDOMAIN
Write-Host "用户域: $domain"

# 获取用户全名（如果可用）
$userfullname = (Get-WMIObject -class Win32_ComputerSystem).Username
Write-Host "完整用户名: $userfullname"

# 获取计算机名
$computername = $env:COMPUTERNAME
Write-Host "计算机名: $computername"

# 获取用户SID
try {
    $currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
    $userSID = $currentUser.User.Value
    Write-Host "用户SID: $userSID"
} catch {
    Write-Host "无法获取用户SID"
}

# 获取用户组信息
try {
    Write-Host "`n用户所属组:"
    $groups = [System.Security.Principal.WindowsIdentity]::GetCurrent().Groups | ForEach-Object {
        try {
            $_.Translate([System.Security.Principal.NTAccount]).Value
        } catch {
            # 如果无法转换，显示SID
            $_.Value
        }
    }
    $groups | ForEach-Object { Write-Host "  $_" }
} catch {
    Write-Host "无法获取用户组信息"
}

Write-Host "`n脚本执行完成！" -ForegroundColor Green

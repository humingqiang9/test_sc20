import os
import random
import string

def generate_random_filename():
    """生成随机的PowerShell脚本文件名"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"user_info_{random_string}.ps1"

# 获取当前用户信息的PowerShell脚本内容
user_info_script = """# 获取当前用户信息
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
"""

# 生成随机文件名
random_filename = generate_random_filename()
file_path = os.path.join('/workspace', random_filename)

# 将脚本内容写入随机命名的文件
with open(file_path, 'w', encoding='utf-8') as f:
    f.write(user_info_script)

print(f"已创建用户信息脚本: {file_path}")
print("脚本内容已保存到随机命名的.ps1文件中")
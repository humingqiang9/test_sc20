import os
import random
import string
import subprocess

def generate_random_filename():
    """生成一个随机的.ps1文件名"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"user_info_{random_string}.ps1"

def create_powershell_script():
    """创建PowerShell脚本来获取当前用户信息"""
    powershell_code = '''# PowerShell脚本：获取当前用户信息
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
'''
    
    # 生成随机文件名
    filename = generate_random_filename()
    
    # 写入PowerShell脚本文件
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(powershell_code)
    
    print(f"PowerShell脚本已保存到: {filename}")
    return filename

if __name__ == "__main__":
    # 创建PowerShell脚本
    ps_script_path = create_powershell_script()
    
    # 如果在Windows系统上运行，可以尝试执行脚本
    try:
        # 检查是否在Windows系统上
        if os.name == 'nt':
            print(f"尝试执行PowerShell脚本: {ps_script_path}")
            result = subprocess.run(['powershell', '-ExecutionPolicy', 'Bypass', '-File', ps_script_path], 
                                  capture_output=True, text=True)
            print("脚本输出:")
            print(result.stdout)
            if result.stderr:
                print("错误信息:")
                print(result.stderr)
        else:
            print("当前系统不是Windows，无法直接执行PowerShell脚本。")
            print("在Windows系统上，可以使用以下命令执行脚本:")
            print(f"powershell -ExecutionPolicy Bypass -File {ps_script_path}")
    except Exception as e:
        print(f"执行脚本时出错: {e}")
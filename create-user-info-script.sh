#!/bin/bash

# 创建一个PowerShell脚本来获取当前用户信息并保存到随机命名的.ps1文件中

# 生成随机文件名
RANDOM_FILE_NAME="user_info_$(($RANDOM % 10000)).ps1"

# 创建PowerShell脚本内容
cat > "$RANDOM_FILE_NAME" << 'EOF'
# 当前用户信息
Write-Host "Current User Information:"
Write-Host "========================"
Write-Host "Username: $env:USERNAME"
Write-Host "Domain: $env:USERDOMAIN"
Write-Host "Computer Name: $env:COMPUTERNAME"
Write-Host "Home Directory: $env:USERPROFILE"
Write-Host "Current Date/Time: $(Get-Date)"
Write-Host "PowerShell Version: $($PSVersionTable.PSVersion)"
EOF

echo "PowerShell script with current user information has been created: $RANDOM_FILE_NAME"

# 同时创建一个包含实际系统用户信息的PowerShell脚本
ACTUAL_USER_INFO_FILE="actual_user_info_$(($RANDOM % 10000)).ps1"

cat > "$ACTUAL_USER_INFO_FILE" << EOF
# Current User Information (from Linux system)
Write-Host "Current User Information:"
Write-Host "========================"
Write-Host "Username: $(whoami)"
Write-Host "User ID: $(id -u)"
Write-Host "Group ID: $(id -g)"
Write-Host "Home Directory: $HOME"
Write-Host "Current Shell: $SHELL"
Write-Host "Current Working Directory: $(pwd)"
Write-Host "Current Date/Time: $(date)"
EOF

echo "PowerShell script with actual system user information has been created: $ACTUAL_USER_INFO_FILE"
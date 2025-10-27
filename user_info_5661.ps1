# 当前用户信息
Write-Host "Current User Information:"
Write-Host "========================"
Write-Host "Username: $env:USERNAME"
Write-Host "Domain: $env:USERDOMAIN"
Write-Host "Computer Name: $env:COMPUTERNAME"
Write-Host "Home Directory: $env:USERPROFILE"
Write-Host "Current Date/Time: $(Get-Date)"
Write-Host "PowerShell Version: $($PSVersionTable.PSVersion)"

# PowerShell скрипт для получения списка процессов и сохранения в файл со случайным именем

# Получаем список процессов
$processes = Get-Process | Select-Object Name, Id, CPU, WorkingSet

# Генерируем случайное имя файла (GUID)
$randomFileName = [System.IO.Path]::GetRandomFileName()
$filePath = Join-Path -Path $PWD -ChildPath $randomFileName

# Сохраняем данные в текстовый файл
$processes | Out-File -FilePath $filePath -Encoding UTF8

Write-Host "Список процессов сохранен в файл: $filePath"
Write-Host ""

# Выводим содержимое файла для проверки
Write-Host "Содержимое файла:"
Get-Content $filePath
#!/bin/bash
# Скрипт для генерации файла со случайным именем, имитирующий работу Rust-программы

# Генерируем случайное имя файла
random_filename="user_data_$(openssl rand -hex 4).json"

# Создаем содержимое файла
cat > "/workspace/$random_filename" << EOF
{
  "name": "Generated User",
  "age": 28
}
EOF

echo "Создан файл со случайным именем: $random_filename"
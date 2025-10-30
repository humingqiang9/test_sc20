import json
import random
import string

# Определяем структуру пользователя
user_data = {
    "name": "Алексей",
    "age": 30
}

# Генерируем случайное имя файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".json"

# Сохраняем данные в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    json.dump(user_data, f, ensure_ascii=False, indent=2)

print(f"Структура пользователя сохранена в файл: {random_filename}")
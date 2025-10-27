import json
import random
import string

# Определение структуры пользователя
user = {
    "name": "John Doe",
    "age": 30
}

# Генерация случайного имени файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".json"

# Сохранение структуры в файл
with open(random_filename, 'w') as file:
    json.dump(user, file)

print(f"User data saved to file: {random_filename}")
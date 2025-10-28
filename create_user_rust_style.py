import json
import random
import string
from dataclasses import dataclass
from typing import Dict, Any

# Имитация структуры Rust с помощью dataclass в Python
@dataclass
class User:
    """Структура User с полями имя и возраст, как в Rust"""
    name: str
    age: int

def generate_random_filename(extension: str = "json") -> str:
    """Генерирует случайное имя файла"""
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"user_data_{random_part}.{extension}"

def save_user_to_file(user: User) -> str:
    """Сохраняет пользователя в файл со случайным именем"""
    filename = generate_random_filename()
    
    user_dict = {
        "name": user.name,
        "age": user.age
    }
    
    with open(filename, 'w', encoding='utf-8') as f:
        json.dump(user_dict, f, ensure_ascii=False, indent=2)
    
    return filename

# Создание экземпляра структуры
user = User(name="Alice", age=30)

# Сохранение в файл со случайным именем
filename = save_user_to_file(user)

print(f"User data saved to file: {filename}")
print(f"User: {user}")

# Также покажем содержимое файла
with open(filename, 'r', encoding='utf-8') as f:
    content = f.read()
    print(f"File content: {content}")
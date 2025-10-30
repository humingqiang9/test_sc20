import tempfile
import os

def print_hello_world():
    print('Привет, мир!')

# Создаем временный файл с уникальным именем
with tempfile.NamedTemporaryFile(mode='w', suffix='.py', delete=False) as temp_file:
    temp_file.write("def print_hello_world():\n    print('Привет, мир!')\n\n# Вызов функции\nprint_hello_world()\n")
    temp_filename = temp_file.name

print(f"Функция сохранена в файл: {temp_filename}")
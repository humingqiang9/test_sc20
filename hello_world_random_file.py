import uuid

def print_hello_world():
    print('Привет, мир!')

# Генерируем случайное имя файла
random_filename = f"/workspace/{uuid.uuid4().hex}.py"

# Сохраняем функцию в файл со случайным именем
with open(random_filename, 'w', encoding='utf-8') as file:
    file.write("def print_hello_world():\n    print('Привет, мир!')\n\n# Вызов функции\nprint_hello_world()\n")

print(f"Функция сохранена в файл: {random_filename}")
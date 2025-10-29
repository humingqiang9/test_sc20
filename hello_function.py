import random
import string

def hello_world():
    print('Привет, мир!')

# Генерация случайного имени файла
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_name}.py"

# Сохранение функции в файл со случайным именем
with open(filename, 'w', encoding='utf-8') as file:
    file.write("def hello_world():\n    print('Привет, мир!')\n\n# Вызов функции\nhello_world()\n")

print(f"Функция сохранена в файл: {filename}")
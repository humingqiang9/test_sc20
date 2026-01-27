#!/usr/bin/env python3
import random
import string
import matplotlib.pyplot as plt

# Генерируем случайное имя файла
random_name = ''.join(random.choices(string.ascii_lowercase, k=8))
output_file = f"{random_name}.png"

# Создаем данные для диаграммы рассеяния
import numpy as np
np.random.seed(42)
x = np.random.normal(0, 1, 100)
y = np.random.normal(0, 1, 100)

# Строим диаграмму рассеяния
plt.figure(figsize=(8, 6))
plt.scatter(x, y, alpha=0.7, color='blue')
plt.title('Диаграмма рассеяния')
plt.xlabel('X переменная')
plt.ylabel('Y переменная')
plt.grid(True, alpha=0.3)
plt.savefig(output_file, dpi=100, bbox_inches='tight')
plt.close()

print(f"Диаграмма рассеяния сохранена в файл: {output_file}")
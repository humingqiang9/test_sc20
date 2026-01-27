#!/usr/bin/env Rscript

# Генерируем случайное имя файла
random_name <- paste0(sample(letters, 8, replace = TRUE), collapse = "")
output_file <- paste0(random_name, ".png")

# Создаем данные для диаграммы рассеяния
x <- rnorm(100)
y <- rnorm(100)

# Строим диаграмму рассеяния
png(output_file)
plot(x, y, 
     main = "Диаграмма рассеяния",
     xlab = "X переменная", 
     ylab = "Y переменная",
     pch = 19,
     col = "blue")
dev.off()

cat("Диаграмма рассеяния сохранена в файл:", output_file, "\n")
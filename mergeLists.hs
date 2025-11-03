-- Функция для объединения двух списков
mergeLists :: [a] -> [a] -> [a]
mergeLists = (++)

-- Альтернативная реализация без использования встроенного оператора
mergeLists' :: [a] -> [a] -> [a]
mergeLists' [] ys = ys
mergeLists' (x:xs) ys = x : mergeLists' xs ys
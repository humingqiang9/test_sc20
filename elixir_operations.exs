# Crear una lista en Elixir
my_list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Filtrar números pares
even_numbers = Enum.filter(my_list, fn x -> rem(x, 2) == 0 end)

# Mapear para elevar al cuadrado
squared_numbers = Enum.map(even_numbers, fn x -> x * x end)

# Mostrar resultados
IO.puts("Lista original: #{inspect(my_list)}")
IO.puts("Números pares: #{inspect(even_numbers)}")
IO.puts("Números pares elevados al cuadrado: #{inspect(squared_numbers)}")

# Guardar resultados en un archivo con nombre aleatorio
random_filename = "result_#{:rand.uniform(10000)}.txt"
File.write(random_filename, """
Lista original: #{inspect(my_list)}
Números pares: #{inspect(even_numbers)}
Números pares elevados al cuadrado: #{inspect(squared_numbers)}
""")

IO.puts("Resultados guardados en: #{random_filename}")
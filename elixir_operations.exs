# Crear una lista en Elixir
list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

# Filtrar números pares
filtered_list = Enum.filter(list, fn x -> rem(x, 2) == 0 end)

# Mapear para elevar al cuadrado los números filtrados
mapped_list = Enum.map(filtered_list, fn x -> x * x end)

# Imprimir resultados
IO.puts("Lista original: #{inspect(list)}")
IO.puts("Números pares: #{inspect(filtered_list)}")
IO.puts("Números pares elevados al cuadrado: #{inspect(mapped_list)}")

# Guardar la lista original, filtrada y mapeada en un archivo
File.write("random_operations_output.txt", """
Lista original: #{inspect(list)}
Números pares: #{inspect(filtered_list)}
Números pares elevados al cuadrado: #{inspect(mapped_list)}
""")
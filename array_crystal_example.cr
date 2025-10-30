# Este es un ejemplo de código Crystal que crea un array, lo ordena y lo guarda en un archivo con nombre aleatorio
# Nota: Este código no se ejecutará en este entorno ya que Crystal no está instalado

# Crear un array de ejemplo con números aleatorios
array = [5, 2, 8, 1, 9, 3]

# Ordenar el array
sorted_array = array.sort

# Generar un nombre de archivo aleatorio
random_filename = "array_#{rand(1000000)}.txt"

# Guardar el array ordenado en el archivo
File.write(random_filename, sorted_array.join(", "))

puts "Array ordenado guardado en: #{random_filename}"
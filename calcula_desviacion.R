# Función para calcular la desviación estándar y guardarla en un archivo con nombre aleatorio

calcular_desviacion_estandar <- function(vector) {
  # Calcular la desviación estándar
  desviacion <- sd(vector, na.rm = TRUE)
  
  # Generar un nombre de archivo aleatorio
  nombre_aleatorio <- paste0("resultado_", paste(sample(c(letters, LETTERS, 0:9), 8), collapse = ""), ".txt")
  
  # Escribir el resultado en el archivo
  writeLines(paste("Desviación estándar:", desviacion), nombre_aleatorio)
  
  # Retornar el nombre del archivo creado y el valor calculado
  return(list(archivo = nombre_aleatorio, desviacion = desviacion))
}

# Ejemplo de uso:
# datos <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
# resultado <- calcular_desviacion_estandar(datos)
# print(resultado)

# Definición de la variable para el nombre del ejecutable
EXECUTABLE_NAME = my_program

# Regla para generar un archivo con nombre aleatorio que contenga el nombre del ejecutable
random_file:
	@filename=$$(mktemp --suffix=.txt); \
	echo "$(EXECUTABLE_NAME)" > "$$filename"; \
	echo "Nombre del ejecutable guardado en archivo: $$filename"

.PHONY: random_file
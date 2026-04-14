package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func main() {
	// Inicializar generador de números aleatorios
	rand.Seed(time.Now().UnixNano())

	// Crear un slice vacío
	numeros := []int{}

	// Agregar elementos al slice
	numeros = append(numeros, 10, 20, 30, 40, 50)
	numeros = append(numeros, 60)
	numeros = append(numeros, []int{70, 80, 90, 100}...)

	fmt.Println("Slice con elementos:", numeros)

	// Generar nombre de archivo aleatorio
	nombreArchivo := fmt.Sprintf("archivo_%d.txt", rand.Intn(10000))

	// Convertir slice a string para guardar
	contenido := fmt.Sprintf("%v\n", numeros)

	// Guardar en archivo
	err := os.WriteFile(nombreArchivo, []byte(contenido), 0644)
	if err != nil {
		fmt.Println("Error al guardar el archivo:", err)
		return
	}

	fmt.Println("Archivo guardado como:", nombreArchivo)
}

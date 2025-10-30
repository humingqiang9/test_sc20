#!/usr/bin/env ruby

# Información de contacto como hash
contacto = {
  nombre: "Juan Pérez",
  telefono: "555-1234",
  correo: "juan.perez@example.com",
  direccion: "Calle Falsa 123"
}

# Generar un nombre de archivo aleatorio
nombre_archivo = "contacto_#{rand(1000..9999)}.txt"

# Guardar el hash en el archivo
File.open(nombre_archivo, 'w') do |f|
  f.write(contacto.to_s)
end

puts "Información de contacto guardada en: #{nombre_archivo}"
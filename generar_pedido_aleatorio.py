import random
import string
from datetime import datetime
import pedido_pb2

def generar_nombre_aleatorio(longitud=10):
    """Genera un nombre aleatorio para el archivo"""
    caracteres = string.ascii_lowercase + string.digits
    return ''.join(random.choice(caracteres) for _ in range(longitud))

def crear_pedido_ejemplo():
    """Crea un mensaje de ejemplo de Pedido"""
    pedido = pedido_pb2.Pedido()
    
    # Asignar valores al pedido
    pedido.id_pedido = random.randint(1000, 9999)
    pedido.cliente_nombre = f"Cliente_{random.randint(1, 100)}"
    pedido.cliente_email = f"cliente{random.randint(1, 100)}@ejemplo.com"
    pedido.total = round(random.uniform(10.0, 1000.0), 2)
    pedido.fecha_pedido = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    pedido.estado = random.choice(["pendiente", "procesando", "enviado", "entregado"])
    
    # Agregar algunos items al pedido
    for i in range(random.randint(1, 5)):
        item = pedido.items.add()
        item.id_producto = random.randint(1, 1000)
        item.nombre_producto = f"Producto_{random.randint(1, 50)}"
        item.cantidad = random.randint(1, 10)
        item.precio_unitario = round(random.uniform(5.0, 500.0), 2)
    
    return pedido

# Crear un pedido de ejemplo
pedido_ejemplo = crear_pedido_ejemplo()

# Generar un nombre de archivo aleatorio
nombre_archivo = f"/workspace/{generar_nombre_aleatorio()}.bin"

# Guardar el mensaje serializado en el archivo
with open(nombre_archivo, 'wb') as f:
    f.write(pedido_ejemplo.SerializeToString())

print(f"Pedido guardado en: {nombre_archivo}")
print(f"Contenido del pedido: {pedido_ejemplo}")
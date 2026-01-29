/**
 * Protocolo para dispositivos conectables en Swift
 * 
 * Este protocolo define la interfaz estándar para dispositivos
 * que pueden conectarse, desconectarse y transmitir datos.
 */

import Foundation

/// Protocolo que define la interfaz para dispositivos conectables
protocol Conectable {
    /// Identificador único del dispositivo
    var id: String { get }
    
    /// Nombre descriptivo del dispositivo
    var nombre: String { get set }
    
    /// Estado actual de la conexión
    var estaConectado: Bool { get }
    
    /// Conecta el dispositivo
    /// - Returns: true si la conexión fue exitosa, false en caso contrario
    func conectar() -> Bool
    
    /// Desconecta el dispositivo
    /// - Returns: true si la desconexión fue exitosa, false en caso contrario
    func desconectar() -> Bool
    
    /// Envía datos al dispositivo
    /// - Parameter datos: Los datos a enviar
    /// - Returns: true si los datos se enviaron correctamente
    func enviar(_ datos: Data) -> Bool
    
    /// Recibe datos del dispositivo
    /// - Returns: Los datos recibidos, o nil si no hay datos
    func recibir() -> Data?
}

/// Protocolo opcional para dispositivos que soportan descubrimiento de servicios
protocol Descubrible {
    /// Lista de servicios disponibles en el dispositivo
    var servicios: [String] { get }
    
    /// Descubre los servicios del dispositivo
    func descubrirServicios()
}

/// Protocolo para dispositivos con capacidad de retención de conexión
protocol RetencionConexion {
    /// Tiempo máximo de espera para reconectar (en segundos)
    var tiempoMaximoReconexion: TimeInterval { get set }
    
    /// Intento automático de reconexión
    func reconectar()
}

/// Extensión con implementación por defecto para el protocolo Conectable
extension Conectable {
    func conectar() -> Bool {
        print("Intentando conectar a \(nombre) [\(id)]...")
        // Lógica de conexión específica del dispositivo
        return true
    }
    
    func desconectar() -> Bool {
        print("Desconectando \(nombre) [\(id)]...")
        return true
    }
    
    func enviar(_ datos: Data) -> Bool {
        guard estaConectado else {
            print("Error: Dispositivo no conectado")
            return false
        }
        print("Enviando \(datos.count) bytes a \(nombre)")
        return true
    }
    
    func recibir() -> Data? {
        guard estaConectado else {
            print("Error: Dispositivo no conectado")
            return nil
        }
        print("Recibiendo datos de \(nombre)")
        return Data()
    }
}

/// Ejemplo de implementación: Dispositivo Bluetooth LE
struct DispositivoBLE: Conectable, Descubrible {
    let id: String
    var nombre: String
    var estaConectado: Bool = false
    var servicios: [String] = []
    
    func descubrirServicios() {
        print("Descubriendo servicios de \(nombre)...")
        servicios = ["service_1", "service_2", "service_3"]
    }
}

/// Ejemplo de uso
#if canImport(UIKit) || canImport(AppKit)
func ejemploUso() {
    let dispositivo = DispositivoBLE(
        id: "BLE-001",
        nombre: "Sensor de Temperatura"
    )
    
    dispositivo.conectar()
    dispositivo.descubrirServicios()
    
    let datos = " temperatura:25°C ".data(using: .utf8) ?? Data()
    dispositivo.enviar(datos)
    
    let respuesta = dispositivo.recibir()
    dispositivo.desconectar()
}
#endif

import Foundation

/// Protocolo que define la funcionalidad básica para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Indica si el dispositivo está actualmente conectado
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// ID único del dispositivo
    var identifier: String { get }
    
    /// Intenta conectar el dispositivo
    /// - Returns: True si la conexión fue exitosa, false en caso contrario
    func connect() -> Bool
    
    /// Desconecta el dispositivo
    /// - Returns: True si la desconexión fue exitosa, false en caso contrario
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible para conexión
    /// - Returns: True si el dispositivo está disponible, false en caso contrario
    func isAvailable() -> Bool
}

/// Extensión del protocolo con funcionalidades comunes
extension ConnectableDevice {
    /// Conecta el dispositivo si no está conectado y está disponible
    /// - Returns: True si se logró conectar, false en caso contrario
    func connectIfNeeded() -> Bool {
        if !isConnected && isAvailable() {
            return connect()
        }
        return isConnected
    }
}
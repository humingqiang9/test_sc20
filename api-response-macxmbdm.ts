// Definición del tipo para una respuesta de API genérica
interface ApiResponse<T = any> {
  data: T;
  status: number;
  message?: string;
  error?: string;
  timestamp: string;
  success: boolean;
}

// Ejemplo de uso con un tipo específico
interface User {
  id: number;
  name: string;
  email: string;
}

// Tipo específico para una respuesta de usuario
type UserApiResponse = ApiResponse<User>;

export { ApiResponse, UserApiResponse, User };
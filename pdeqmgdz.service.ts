import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: number;
  username: string;
  email: string;
  // otros campos según sea necesario
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  constructor() {
    // Verificar si hay un usuario en sessionStorage o localStorage al iniciar
    this.checkStoredUser();
  }

  private checkStoredUser(): void {
    const storedUser = sessionStorage.getItem('currentUser');
    if (storedUser) {
      this.currentUserSubject.next(JSON.parse(storedUser));
    }
  }

  login(username: string, password: string): Observable<any> {
    // Simulación de una llamada de autenticación
    return new Observable(observer => {
      // Simulación de petición HTTP
      setTimeout(() => {
        // Simulación de respuesta exitosa
        if (username && password) {
          const user: User = {
            id: 1,
            username: username,
            email: 'user@example.com'
          };
          
          // Almacenar usuario en sessionStorage
          sessionStorage.setItem('currentUser', JSON.stringify(user));
          this.currentUserSubject.next(user);
          
          observer.next({ success: true, user });
          observer.complete();
        } else {
          observer.error({ message: 'Credenciales inválidas' });
        }
      }, 1000);
    });
  }

  logout(): void {
    // Eliminar usuario de sessionStorage
    sessionStorage.removeItem('currentUser');
    this.currentUserSubject.next(null);
  }

  isLoggedIn(): boolean {
    return this.currentUserSubject.value !== null;
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  register(userData: any): Observable<any> {
    // Simulación de registro de usuario
    return new Observable(observer => {
      setTimeout(() => {
        // Simulación de respuesta exitosa
        observer.next({ success: true, message: 'Usuario registrado exitosamente' });
        observer.complete();
      }, 1000);
    });
  }
}
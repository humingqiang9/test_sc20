import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: number;
  username: string;
  email: string;
  token: string;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  constructor() {
    // Cargar usuario desde localStorage si existe
    const savedUser = this.getStoredUser();
    if (savedUser) {
      this.currentUserSubject.next(savedUser);
    }
  }

  public get currentUser(): User | null {
    return this.currentUserSubject.value;
  }

  login(username: string, password: string): Observable<any> {
    // Simulación de llamada a API de autenticación
    return new Observable(observer => {
      // Simular retraso de red
      setTimeout(() => {
        if (username === 'admin' && password === '123456') {
          const user: User = {
            id: 1,
            username: username,
            email: 'admin@example.com',
            token: 'fake-jwt-token'
          };
          
          this.setStoredUser(user);
          this.currentUserSubject.next(user);
          observer.next({ success: true, user });
        } else {
          observer.error({ message: 'Credenciales inválidas' });
        }
      }, 1000);
    });
  }

  logout(): void {
    localStorage.removeItem('currentUser');
    this.currentUserSubject.next(null);
  }

  register(userData: any): Observable<any> {
    return new Observable(observer => {
      setTimeout(() => {
        // Simular registro exitoso
        const user: User = {
          id: userData.id || 2,
          username: userData.username,
          email: userData.email,
          token: 'fake-jwt-token'
        };
        
        this.setStoredUser(user);
        this.currentUserSubject.next(user);
        observer.next({ success: true, user });
      }, 1000);
    });
  }

  isAuthenticated(): boolean {
    return this.currentUser !== null;
  }

  private getStoredUser(): User | null {
    const userStr = localStorage.getItem('currentUser');
    return userStr ? JSON.parse(userStr) : null;
  }

  private setStoredUser(user: User): void {
    localStorage.setItem('currentUser', JSON.stringify(user));
  }
}
import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl: string = 'https://api.example.com'; // Замените на ваш базовый URL

  constructor(private http: HttpClient) { }

  /**
   * Метод для выполнения GET-запроса
   * @param endpoint Конечная точка API
   * @returns Observable с данными
   */
  getData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * Метод для выполнения POST-запроса
   * @param endpoint Конечная точка API
   * @param data Данные для отправки
   * @returns Observable с ответом
   */
  postData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<T>(url, data, { headers });
  }

  /**
   * Метод для выполнения PUT-запроса
   * @param endpoint Конечная точка API
   * @param data Данные для отправки
   * @returns Observable с ответом
   */
  putData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<T>(url, data, { headers });
  }

  /**
   * Метод для выполнения DELETE-запроса
   * @param endpoint Конечная точка API
   * @returns Observable с ответом
   */
  deleteData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }
}
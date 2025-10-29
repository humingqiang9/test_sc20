import { Injectable } from '@angular/core';
import { HttpClient, HttpParams, HttpHeaders } from '@angular/common/http';
import { Observable, of } from 'rxjs';
import { map, catchError, retry } from 'rxjs/operators';

export interface ApiResponse<T = any> {
  data?: T;
  message?: string;
  status?: number;
}

@Injectable({
  providedIn: 'root'
})
export class ApiDataService {
  private apiUrl = 'https://jsonplaceholder.typicode.com'; // Example API

  constructor(private http: HttpClient) { }

  /**
   * GET request with optional parameters
   */
  get<T>(endpoint: string, params?: any): Observable<ApiResponse<T>> {
    let httpParams = new HttpParams();
    
    if (params) {
      Object.keys(params).forEach(key => {
        httpParams = httpParams.set(key, params[key]);
      });
    }

    return this.http.get<T>(`${this.apiUrl}/${endpoint}`, { params: httpParams })
      .pipe(
        map(data => ({ data, status: 200 })),
        retry(2),
        catchError(error => {
          console.error('API GET error:', error);
          return of({ message: error.message, status: error.status });
        })
      );
  }

  /**
   * POST request
   */
  post<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });

    return this.http.post<T>(`${this.apiUrl}/${endpoint}`, body, { headers })
      .pipe(
        map(data => ({ data, status: 201 })),
        catchError(error => {
          console.error('API POST error:', error);
          return of({ message: error.message, status: error.status });
        })
      );
  }

  /**
   * PUT request
   */
  put<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });

    return this.http.put<T>(`${this.apiUrl}/${endpoint}`, body, { headers })
      .pipe(
        map(data => ({ data, status: 200 })),
        catchError(error => {
          console.error('API PUT error:', error);
          return of({ message: error.message, status: error.status });
        })
      );
  }

  /**
   * DELETE request
   */
  delete<T>(endpoint: string): Observable<ApiResponse<T>> {
    return this.http.delete<T>(`${this.apiUrl}/${endpoint}`)
      .pipe(
        map(data => ({ data, status: 200 })),
        catchError(error => {
          console.error('API DELETE error:', error);
          return of({ message: error.message, status: error.status });
        })
      );
  }
}
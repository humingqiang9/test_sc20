// Angular Module with Components and Services
import { NgModule, Component, Injectable } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { Observable, of } from 'rxjs';

// Service
@Injectable({
  providedIn: 'root'
})
export class UserService {
  constructor() { }

  getUser(): Observable<any> {
    // Simulating an API call with a mock user object
    const mockUser = {
      id: 1,
      name: 'John Doe',
      email: 'john.doe@example.com',
      role: 'admin'
    };
    
    return of(mockUser);
  }
}

// Component
@Component({
  selector: 'app-user',
  template: `
    <div>
      <h2>User Component</h2>
      <p>Welcome, {{ user?.name }}!</p>
      <button (click)="loadUser()">Load User</button>
    </div>
  `,
  styleUrls: ['./user.component.css']
})
export class UserComponent {
  user: any;

  constructor(private userService: UserService) {}

  loadUser() {
    this.userService.getUser().subscribe(data => {
      this.user = data;
    });
  }
}

// App Component
@Component({
  selector: 'app-root',
  template: `
    <div>
      <h1>{{ title }}</h1>
      <app-user></app-user>
    </div>
  `,
  styleUrls: ['./app.component.css']
})
export class AppComponent {
  title = 'Angular Module Example';
}

// Module
@NgModule({
  declarations: [
    AppComponent,
    UserComponent
  ],
  imports: [
    BrowserModule
  ],
  providers: [],
  bootstrap: [AppComponent]
})
export class AppModule { }

// Export all for usage
export { UserService as RandomUserService };
export { UserComponent as RandomUserComponent };
export { AppComponent as RandomAppComponent };
export { AppModule as RandomAppModule };
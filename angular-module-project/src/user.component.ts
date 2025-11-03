import { Component } from '@angular/core';
import { UserService } from './user.service';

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
import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  avatar: string;
  bio: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-container">
      <div class="profile-header">
        <img [src]="userProfile.avatar" [alt]="'Profile of ' + userProfile.firstName + ' ' + userProfile.lastName" class="profile-avatar">
        <div class="profile-basic-info">
          <h1>{{ userProfile.firstName }} {{ userProfile.lastName }}</h1>
          <p class="user-status" [class.active]="userProfile.isActive" [class.inactive]="!userProfile.isActive">
            {{ userProfile.isActive ? 'Active' : 'Inactive' }}
          </p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Email:</label>
          <span>{{ userProfile.email }}</span>
        </div>
        
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{ userProfile.phone }}</span>
        </div>
        
        <div class="detail-item">
          <label>Member Since:</label>
          <span>{{ userProfile.joinDate | date:'mediumDate' }}</span>
        </div>
        
        <div class="detail-item bio-section">
          <label>About:</label>
          <p>{{ userProfile.bio }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .profile-basic-info h1 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .user-status {
      padding: 4px 12px;
      border-radius: 20px;
      font-size: 14px;
      font-weight: bold;
    }
    
    .user-status.active {
      background-color: #d4edda;
      color: #155724;
    }
    
    .user-status.inactive {
      background-color: #f8d7da;
      color: #721c24;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 15px;
      padding: 8px 0;
    }
    
    .detail-item label {
      font-weight: bold;
      width: 120px;
      color: #555;
    }
    
    .detail-item span, .detail-item p {
      flex: 1;
      color: #333;
    }
    
    .bio-section label {
      vertical-align: top;
    }
    
    .bio-section p {
      margin: 0;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    avatar: 'https://via.placeholder.com/100x100/007bff/ffffff?text=JD',
    bio: 'Software developer with 5 years of experience specializing in web technologies. Passionate about creating user-friendly applications and solving complex problems.',
    joinDate: new Date('2020-05-15'),
    isActive: true
  };

  constructor() { }

  ngOnInit(): void {
    // Component initialization logic would go here
  }
}
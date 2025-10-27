import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  address: string;
  avatar: string;
  bio: string;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img [src]="userProfile.avatar" alt="{{userProfile.name}}" class="avatar">
          <h1>{{userProfile.name}}</h1>
        </div>
        <div class="profile-details">
          <div class="detail-item">
            <label>Email:</label>
            <span>{{userProfile.email}}</span>
          </div>
          <div class="detail-item">
            <label>Phone:</label>
            <span>{{userProfile.phone}}</span>
          </div>
          <div class="detail-item">
            <label>Address:</label>
            <span>{{userProfile.address}}</span>
          </div>
          <div class="detail-item">
            <label>Member Since:</label>
            <span>{{userProfile.joinDate | date}}</span>
          </div>
          <div class="detail-item bio-section">
            <label>Bio:</label>
            <p>{{userProfile.bio}}</p>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
    }
    
    .profile-card {
      background: white;
      border-radius: 10px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      max-width: 500px;
      padding: 30px;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 15px;
    }
    
    .profile-header h1 {
      margin: 0;
      color: #333;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 15px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      width: 120px;
      color: #555;
    }
    
    .detail-item span {
      flex: 1;
      color: #333;
    }
    
    .bio-section p {
      margin: 0;
      color: #666;
      line-height: 1.5;
    }
  `]
})
export class UserProfileNayjo7e1Component implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main St, New York, NY 10001',
    avatar: 'https://via.placeholder.com/100x100',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating user-friendly applications.',
    joinDate: new Date('2022-01-15')
  };

  constructor() { }

  ngOnInit(): void {
  }
}
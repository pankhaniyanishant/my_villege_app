# Admin Panel Documentation

## Overview
A comprehensive admin panel system for managing all village content and services. The admin interface provides CRUD (Create, Read, Update, Delete) operations for all major sections of the My Village app.

## Admin Access

### Static Admin Credentials
- **Username**: `admin`
- **Password**: `admin123`

### Accessing Admin Panel
1. From the Home Screen, tap the **Admin Panel** icon (gear icon) in the top-right corner
2. Enter the admin credentials
3. You'll be redirected to the Admin Dashboard

## Admin Dashboard Features

The dashboard displays 7 main management sections:

### 1. **News & Announcements**
- **Icon**: 📰 Newspaper
- **Features**:
  - Create news articles and announcements
  - Categorize content as "News" or "Announcement"
  - Edit existing content
  - Delete content
  - View all news/announcements in list format

**Firebase Collection**: `news_announcements`

### 2. **Education**
- **Icon**: 🎓 School
- **Features**:
  - Manage educational resources and programs
  - Add institutions, courses, and training information
  - Include contact information and location
  - Full CRUD operations

**Firebase Collection**: `education`

### 3. **Health & Emergency**
- **Icon**: 🏥 Local Hospital
- **Features**:
  - Manage health services and emergency contacts
  - Add hospital, clinic, and emergency service information
  - Include contact details and location
  - Full CRUD operations

**Firebase Collection**: `emergency_health`

### 4. **Jobs & Business**
- **Icon**: 💼 Work
- **Features**:
  - Post job opportunities
  - Add business listings and opportunities
  - Include company contact and location
  - Full CRUD operations

**Firebase Collection**: `jobs_business`

### 5. **Agriculture**
- **Icon**: 🌾 Agriculture
- **Features**:
  - Share agricultural information and resources
  - Add farming techniques and crop information
  - Include expert contact details
  - Full CRUD operations

**Firebase Collection**: `agriculture`

### 6. **Services**
- **Icon**: 🔧 Miscellaneous Services
- **Features**:
  - Manage village services (plumbing, electricity, etc.)
  - Add service providers
  - Include service details and contact information
  - Full CRUD operations

**Firebase Collection**: `services`

### 7. **Events**
- **Icon**: 📅 Event
- **Features**:
  - Create and manage community events
  - Set event dates
  - Add organizer information
  - Include location details
  - Full CRUD operations with date picker

**Firebase Collection**: `events`

## Data Models

### NewsModel
```dart
- id: String
- title: String
- content: String
- category: String (news/announcement)
- createdAt: DateTime
- updatedAt: DateTime
- imageUrl: String (optional)
- isActive: boolean
```

### ContentModel (for Education, Health, Jobs, Agriculture, Services)
```dart
- id: String
- title: String
- description: String
- category: String
- contactInfo: String (optional)
- location: String (optional)
- createdAt: DateTime
- updatedAt: DateTime
- imageUrl: String (optional)
- isActive: boolean
- additionalInfo: Map<String, dynamic> (optional)
```

### EventModel
```dart
- id: String
- title: String
- description: String
- eventDate: DateTime
- location: String (optional)
- organizerName: String (optional)
- organizerContact: String (optional)
- createdAt: DateTime
- updatedAt: DateTime
- imageUrl: String (optional)
- isActive: boolean
```

## Features

### Common Features Across All Sections
1. **Add New Content**
   - Floating action button (FAB) to add new content
   - Form dialog with required fields
   - Field validation before submission

2. **List View**
   - Display all content in card format
   - Show key information with truncation
   - Last updated date display

3. **Edit Content**
   - Tap menu button on any card
   - Select "Edit" option
   - Pre-filled form with existing data
   - Save changes with one click

4. **Delete Content**
   - Tap menu button on any card
   - Select "Delete" option
   - Confirmation dialog before deletion
   - Immediate removal from Firebase

5. **Dark Mode Support**
   - Full dark mode compatibility
   - Theme-aware dialogs and forms
   - Consistent color scheme across all sections

### Specific Features

#### News & Announcements
- Category selection (News vs Announcement)
- Dropdown selector for category
- Large content area for detailed news

#### Events
- Date picker for event scheduling
- Calendar integration
- Event date display in list view

## File Structure

```
lib/
├── admin/
│   ├── admin_login_screen.dart         # Admin login with static credentials
│   ├── admin_dashboard.dart            # Main dashboard with navigation
│   └── sections/
│       ├── news_management.dart        # News & announcements management
│       ├── content_management_screen.dart  # Reusable content management
│       ├── management_screens.dart     # Education, Health, Jobs, Agriculture, Services
│       └── events_management.dart      # Events management
├── models/
│   └── admin/
│       ├── news_model.dart             # News data model
│       ├── content_model.dart          # Content data model
│       └── event_model.dart            # Event data model
├── services/
│   └── admin_service.dart              # Firebase CRUD operations
```

## Firebase Collections

The following Firebase Firestore collections are used:

1. `news_announcements` - News and announcement content
2. `education` - Educational resources
3. `emergency_health` - Health and emergency services
4. `jobs_business` - Job and business opportunities
5. `agriculture` - Agricultural information
6. `services` - Village services
7. `events` - Community events

## Usage Guide

### Creating Content
1. Navigate to the desired section from the dashboard
2. Tap the FAB button (+) to add new content
3. Fill in all required fields (marked with *)
4. Tap "CREATE" to save to Firebase

### Editing Content
1. Find the content in the list
2. Tap the menu (three dots) on the card
3. Select "Edit"
4. Modify the fields as needed
5. Tap "UPDATE" to save changes

### Deleting Content
1. Find the content in the list
2. Tap the menu (three dots) on the card
3. Select "Delete"
4. Confirm the deletion in the dialog
5. Content is immediately removed from Firebase

### Logout
- Tap the logout icon in the dashboard app bar
- Confirm logout
- Return to user home screen

## Security Notes

⚠️ **Important**: The current implementation uses static admin credentials hardcoded in the app. For production:
- Use proper authentication (Firebase Auth for admin)
- Implement role-based access control (RBAC)
- Use Firebase Security Rules to restrict admin access
- Store credentials securely
- Implement audit logging
- Add rate limiting and security monitoring

## Future Enhancements

Potential features for future versions:
- Image upload functionality
- Rich text editor for content
- Bulk operations (multi-select, batch delete)
- Content scheduling (publish at specific times)
- Analytics dashboard
- User management for multiple admins
- Backup and restore functionality
- Content approval workflow
- Advanced search and filtering

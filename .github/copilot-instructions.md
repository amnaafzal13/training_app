# AI Coding Assistant Instructions for Training App

## Project Overview
This is a Flutter-based training application for job skill assessments. It features user authentication, role-based access (user/admin), and categorized quiz tests for different professions like parking workers, security guards, and cleaners.

## Architecture
- **State Management**: Stateful widgets with callback props for data flow
- **Navigation**: Mix of named routes and programmatic navigation (incomplete for admin routes)
- **Persistence**: SharedPreferences for user sessions and app data
- **Data Structure**: JSON-serialized user objects and sample category data embedded in code

## Key Components
- `main.dart`: App root with user state management and sample user database
- `screens/login_screen.dart`: Authentication with auto-login via SharedPreferences
- `screens/dashboard_screen.dart`: Category selection and test initiation
- `utils/data_storage.dart`: Data persistence utilities (partially implemented)

## Critical Workflows
- **Login Flow**: Email/password validation against hardcoded users, auto-login on app restart
- **Role Navigation**: Users go to dashboard, admins attempt '/admin' route (not implemented)
- **Test Initiation**: Categories with question counts, special manual guide for parking worker
- **Logout**: Clear SharedPreferences and reset to login screen

## Project Conventions
- **User Data**: Stored as JSON in SharedPreferences under 'user' key
- **Sample Users**: 
  - user@test.com / 123456 (role: user)
  - admin@test.com / admin123 (role: admin)
- **Category Structure**: Maps with id, name, urduName, icon, questionCount
- **Color Scheme**: Green theme (#3F8858), blue gradients for headers
- **RTL Support**: Planned but not fully implemented (commented code exists)

## Common Patterns
- **Error Handling**: Try-catch for user validation, ScaffoldMessenger for user feedback
- **Async Operations**: SharedPreferences access wrapped in async methods
- **Widget Construction**: Card-based layouts with elevation and rounded corners
- **Navigation**: pushReplacement for login->dashboard, pushAndRemoveUntil for logout

## Incomplete Features
- Admin dashboard/screen
- Actual test screens and questions
- Full data_storage implementation (mostly commented)
- Provider-based state management (commented imports)
- Model classes (User, Category - referenced but not present)

## Build & Run
```bash
flutter run
```
Note: Current build fails due to missing routes and incomplete navigation.

## Debugging Tips
- Check SharedPreferences for 'user' key to verify login state
- Use print statements for navigation debugging (already present in code)
- Sample categories have 0 questions for "coming soon" state

## File Organization
- `lib/screens/`: UI screens
- `lib/utils/`: Utility classes for data handling
- `lib/main.dart`: App entry point

Reference: `lib/screens/dashboard_screen.dart` for category display patterns, `lib/screens/login_screen.dart` for auth flow.
# 🚗 Car Culture - Mobile App Development Project (COMP3130)

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=flat&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)

This repository contains the Flutter mobile application project for COMP3130 - Mobile Application Development.

## ✨ Latest Updates (Week 10 - Thursday 15 May)

### 🔑 Login Screen Implementation
- Created `login_page.dart` with modern UI design
- Integrated with main application flow
- Features implemented:
  - Basic app icon with "Rev up your passion" text
  - Username/password input fields
  - Forgot password option
  - Multiple sign-in options
  - Styled everything nicely
  - Designed a logo and implemented it
  - Implemented a custom font called `BunkenTechSans`


### 🔑 Firebase Authentication Implementation

- Set up a Firebase project with Authentication enabled (Email/Password sign-in).
- Connected Firebase to the Flutter app using the FlutterFire CLI for a faster and cleaner setup process.
- Integrated Firebase into the project via `firebase_options.dart` and proper initialization in `main.dart`.
- Created a placeholder `home_page.dart` for redirection after login (required for navigation logic).
- Successfully implemented a very basic login flow that forwards the user to the home page upon successful sign-in.


### 🔐 Register Page Implementation & UI Enhancements
- Fully functional login with email and password
- Implemented error handling for login and registration failures
- Fixed keyboard scroll glitch on login and register screens
- Added sign-up screen `register_page.dart` & login/register toggle in `login_or_register.dart` (called in `auth_page.dart`)
- Completed Firebase Auth integration for login and registration flow


## ✨ Latest Updates (Week 10 - Friday 16 May)


### Forgot Password Page Implementation
- Implemented forgot_password_page.dart using Firebase's FirebaseAuth.instance.sendPasswordResetEmail to handle password reset requests

- Integrated the Forgot Password page with the login screen

- Verified that the password reset functionality works as expected through testing



### Main Page Implmentation 

- Setup Firestone Database
- Created Navbar Component and called it in `home_page.dart`
- Integrated Firestore to dynamically fetch and display stories and posts, replacing hardcoded data.
- Implemented Firestore actions: like toggling, share snackbar, and comment navigation placeholder.
- Added a custom gold/black-themed CustomNavBar component, placed at the bottom of the home page..
- Drafted `CreatePostPage.dart` for users to submit captions, connected to Firestore and accessible via the nav bar.



## ✨ Latest Updates (Week 11 - Tuesday 20 May)
### 📦 Firebase Storage & Profile Picture Upload

- Set up Firebase Storage for handling image uploads.
- Created a profile page with profile picture upload functionality, allowing users to set and display their profile pictures (shown on posts and the profile page).
- Enabled users to upload or take photos for the app's main features.
- Users can now upload or capture images and share them as posts.


## ✨ Latest Updates (Week 11 - Wednesday 22 May)
### 🆕 Home Page Styling,Username Management, Post Ownership, and Deletion

- Improved the overall look and feel of the home page; enhanced image quality and wired up stories properly.
- Tapping on images now opens them in a full-screen story view.
- Users now set a username during registration (stored in Firestore and editable later).
- Updated the profile page to allow username changes, which now automatically reflect on all past posts and stories.
- Posts and stories display the current username from the user profile.
- Only post owners see the delete option in the three-dot menu and can delete their posts with confirmation.
- Post creation now always pulls the latest username from the user profile.

## ✨ Latest Updates (Week 11 - Thursday 23 May)
### 🛠️ Bug Fixes, UI Polish & Profile Improvements

- Fixed image upload issues on some Android devices.
- Improved error messages for failed uploads and login attempts.
- Polished the profile page layout and added loading indicators for profile images.
- Enhanced the post creation flow with better validation and clearer feedback.
- Updated the navigation bar icons for better clarity and accessibility.
- Refactored authentication logic for smoother user experience and fewer edge case errors.
- Added support for persistent login, keeping users signed in after app restart.
- Minor performance optimizations and code cleanup.

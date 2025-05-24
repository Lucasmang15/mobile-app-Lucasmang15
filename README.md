# Car Culture - Mobile App Development - Implementation - Deliverable 2

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=flat&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=flat&logo=Firebase&logoColor=white)

**Student Id:** 47449705 
**Student Name:** Lucas Mangos

---

## 01. Brief Description of Project

Car Culture is a comprehensive mobile application designed to immerse users in the vibrant world of automotive enthusiasm. It serves as a central hub for car enthusiasts, providing up-to-date news, detailed vehicle information, and a dynamic event finder. The app offers a robust login system, allowing users to create accounts and save their favorite content, and fosters a sense of community through event discovery and personalized collections.

---

## 02. How the App Works

- Users can sign up, log in, and manage their profile.
- Post car photos, add captions, and share locations.
- View and interact with a real-time feed of posts.
- Add and view 24-hour stories (like Instagram).
- Like posts, comment (placeholder), and share.
- Search for car models and view detailed specs.
- Discover and save local car events via an interactive map.
- Save favorite cars, articles, and events for quick access.
- All data is synced in real-time using Firebase.

---

## Tech Stack

### Mobile App Development
- **Flutter:** Cross-platform framework for Android and iOS.

### Backend Services
- **Firebase:**  
  - Authentication  
  - Firestore Database  
  - Firebase Storage  
  - Analytics

**Why Firebase?**
- Real-time updates for posts, stories, and events.
- Scalable and reliable backend.
- Easy integration with Flutter.

---

## 03. Design Differences from Previous Deliverable

After receiving feedback that the original app did not meet the brief, I made significant changes to better align with the expectations. The initial concept, **Car Culture**, functioned as a car news and information aggregator. It lacked user-generated content and meaningful use of mobile device features.

#### 1. Core Concept Shift
- **Before:** A car news, lookup, and event app that pulled information from external sources.
- **Now:** A **car spotting app** where users take photos of interesting cars, upload them with captions and locations — like a niche social platform for car enthusiasts.

#### 2. User-Generated Content
- **Before:** All content (news, car specs, events) came from third-party sources.
- **Now:** The content is fully **created by users** — they upload sightings, interact with posts, and build a profile.

#### 3. Use of Mobile Features
- **Before:** Minimal use — only GPS for locating events.
- **Now:** Leverages the **camera** to capture car images and **GPS** to geotag where the photo was taken — directly utilizing mobile hardware.

#### 4. Social and Community Features
- **Before:** No real social interaction — just bookmarking content.
- **Now:** Users can **like**, **comment**, and **follow profiles**, creating an engaging social experience similar to Instagram, but focused on car sightings.

#### 5. Data Sourcing
- **Before:** Depended on external APIs and sources, which weren’t clearly defined.
- **Now:** Content is 100% user-driven, removing the need for sourcing external data and simplifying development.

---


## 04. User Profiles and Analysis

**User Personas:**
- Alex (Aspiring Enthusiast): Needs reliable info, easy specs, and community events.
- Sarah (Informed Buyer): Needs detailed specs, price comparisons, and buying advice.
- Max (Community Driver): Needs event finder and easy event details.

**Competitive Advantage:**
- Integrates news, car lookup, and events in one app.
- Personalized collections and community-driven features.
- Clean, minimal, and intuitive design.

---

## 05. Devices Used for Development and Testing

- iPhone (iOS)
- Android Emulator
- Chrome (Web)

---

## 06. Additional Information

- **Firebase:** Used for authentication, storage, and real-time database.
- **GitHub:** All code and history tracked in Git.
- **Folder Structure:** See below for a summary.

---

## 07. Screenshots

### Firebase (Backend) Screenshots

#### Firebase Authentication
![Firebase Authentication](Screenshots/Authentication.png)

#### Firestore Database
![Firestore Database](Screenshots/Firestone%20Database.png)

#### Firebase Project Overview
![Firebase Project Overview](Screenshots/Firestone%20overview.png)

#### Firebase Storage
![Firebase Storage](Screenshots/Storage.png)

---

## 08. App Screens (UI)

### Home Page
![Home Page](Screenshots/App%20Screens/Home%20Page%201.png)

### Login Screen
![Login Screen](Screenshots/App%20Screens/Login%20Screen.png)

### Register
![Register](Screenshots/App%20Screens/Register.png)

### Forgot Password
![Forgot Password](Screenshots/App%20Screens/Forgot%20Password.png)

### Profile Screen
![Profile Screen](Screenshots/App%20Screens/Profile%20Screen.png)

### Image Story
![Image Story](Screenshots/App%20Screens/Image%20Story.png)

---

## 09. Folder Structure

```
lib/
  components/        # Reusable UI components
  pages/             # Main app screens (Home, Profile, etc.)
  services/          # Business logic and Firebase interaction
  images/            # App images and assets
  fonts/             # Custom fonts
  main.dart          # App entry point
test/                # Unit, widget, and integration tests
```

---

## 10. Used Dependencies

- flutter
- firebase_auth
- cloud_firestore
- firebase_storage
- image_picker
- mockito (for testing)
- fake_cloud_firestore (for testing)
- and more (see `pubspec.yaml`)

---

## 11. Testing

- **Widget tests:** Validate UI and user flows (see `test/home_page_widget_test.dart`).
- **Unit tests:** Test business logic and helpers (see `test/timestamp_format_test.dart`).
- **Integration tests:** Use `fake_cloud_firestore` for realistic Firebase interaction (see `test/like_service_fake_firestore_test.dart`).

To run all tests:
```sh
flutter test
```

---

## 12. History & Credits

- Developed by Lucas Mangos for Mobile Application Development (2025).
- Inspired by social media platforms for car enthusiasts.
- Uses open-source packages: Flutter, Firebase, fake_cloud_firestore, mockito, and more.

---

## 13. License

This project is for educational purposes. For other use, please contact the author.

# Car Culture - Mobile App Development - Implementation - Deliverable 2

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=flat&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=flat&logo=Firebase&logoColor=white)

**Student Id:** 47833440  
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

- **Refined Scope:** The app has evolved from a general car lookup and event finder into a dedicated car spotting platform, similar to Instagram but focused on car enthusiasts. Now, users can:
    - **Share Car Sightings:** Post photos and details of interesting cars they spot.
    - **Browse Feed:** View a feed of car sightings shared by the community.
    - **Like and Comment:** Engage with posts by liking and commenting, fostering interaction.
    - **User Profiles:** Follow other users and view their car spotting history.
    - **Favorites:** Save favorite car posts for quick access.
    - **User Authentication:** Basic login and account creation.
    - **UI/UX:** Minimal, intuitive design with improved navigation.
- **Removed/Deferred:**
    - News aggregation and article summaries.
    - Price comparison and advanced car comparison features.
    - Calendar integration for events.
    - OTP verification, in-app purchases, and advanced social features.
    - Onboarding screens and redundant navigation.
    - Wireframes/mockups are now limited to implemented screens.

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

<!-- Attach your screenshots and I will update this section with image links and captions. Example: -->
<!-- ![Home Screen](screens/Home%20Screen.png) -->

---

## 08. Folder Structure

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

## 09. Used Dependencies

- flutter
- firebase_auth
- cloud_firestore
- firebase_storage
- image_picker
- mockito (for testing)
- fake_cloud_firestore (for testing)
- and more (see `pubspec.yaml`)

---

## 10. Testing

- **Widget tests:** Validate UI and user flows (see `test/home_page_widget_test.dart`).
- **Unit tests:** Test business logic and helpers (see `test/timestamp_format_test.dart`).
- **Integration tests:** Use `fake_cloud_firestore` for realistic Firebase interaction (see `test/like_service_fake_firestore_test.dart`).

To run all tests:
```sh
flutter test
```

---

## 11. History & Credits

- Developed by Lucas Mangos for Mobile Application Development (2025).
- Inspired by social media platforms for car enthusiasts.
- Uses open-source packages: Flutter, Firebase, fake_cloud_firestore, mockito, and more.

---

## 12. License

This project is for educational purposes. For other use, please contact the author.

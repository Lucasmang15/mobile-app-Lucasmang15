# Car Culture - Mobile App Development - Implementation - Deliverable 2

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=flat&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=flat&logo=Firebase&logoColor=white)

**Student Id:** 47449705 
**Student Name:** Lucas Mangos

---

## 01. Brief Description of Project

Car Culture is a modern, community-driven mobile app for car enthusiasts, built with Flutter and Firebase. The app allows users to share and discover car sightings, interact with posts and stories, and connect with other car lovers in real time. The design features a premium gold/black theme, custom fonts, and high-resolution car imagery (including Lamborghini), delivering a visually striking and intuitive experience. All content is user-generated, and the app is inspired by social platforms like Instagram, but focused on car culture.

---

## 02. How the App Works

- Users can sign up, log in, and manage their profile (including profile picture and username).
- Post car photos, add captions, and share locations. Posts appear instantly in the real-time feed.
- Add and view 24-hour stories (like Instagram). Stories disappear after 24 hours.
- Like posts, comment (placeholder), and share. Verified users have a gold tick next to their name.
- All data is synced in real-time using Firebase Firestore and Storage.

---

## Tech Stack

| Technology   | Description                                 | Badge |
|--------------|---------------------------------------------|-------|
| Flutter      | Cross-platform mobile framework             | ![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=flat&logo=Flutter&logoColor=white) |
| Dart         | Programming language for Flutter            | ![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white) |
| Firebase     | Backend: Auth, Firestore, Storage, Analytics| ![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=flat&logo=Firebase&logoColor=white) |
| Mockito      | Unit & widget test mocking                  | ![Mockito](https://img.shields.io/badge/Mockito-4CAF50?style=flat&logo=Mockito&logoColor=white) |
| fake_cloud_firestore | Firestore mocking for tests          | ![Test](https://img.shields.io/badge/Fake_Cloud_Firestore-607D8B?style=flat&logo=Firebase&logoColor=white) |
| image_picker | Image selection from gallery/camera         | ![Image Picker](https://img.shields.io/badge/Image_Picker-2196F3?style=flat&logo=Image&logoColor=white) |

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

### Login Screen
![Login Screen](Screenshots/App%20Screens/Login%20Screen.png)

### Register
![Register](Screenshots/App%20Screens/Register.png)

### Home Page
![Home Page](Screenshots/App%20Screens/Home%20Page%201.png)
*This screen uses a high-resolution image from Lamborghini and displays the Lamborghini logo as part of the app's visual design.*

### Create Post
![Create Post](Screenshots/App%20Screens/Create%20Post.png)
![Created Post](Screenshots/App%20Screens/Created%20Post.png)

### Image Story 
![Image Story](Screenshots/App%20Screens/Image%20Story.png)
*This screen demonstrates viewing a story from the feed, using a high-resolution image from Lamborghini as an example.*

### Profile Screen
![Profile Screen](Screenshots/App%20Screens/Profile%20Screen.png)

### Forgot Password
![Forgot Password](Screenshots/App%20Screens/Forgot%20Password.png)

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
```yaml
dependencies:
  flutter:
  cupertino_icons:
  firebase_core:
  firebase_auth:
  cloud_firestore:
  firebase_storage:
  image_picker:
  provider:
  path_provider:
  intl:
  uuid:
  equatable:
  cached_network_image:
  shared_preferences:

dev_dependencies:
  flutter_test:
  mockito:
  fake_cloud_firestore:
  test:

# For a complete list, see pubspec.yaml
```

---

## 11. Testing

![Widget Testing - All Tests Passed](Screenshots/tests.png)

- **Widget tests:** Validate UI and user flows (see `test/home_page_test.dart` and `test/home_page_widget_test.dart`).
- **Unit tests:** Test business logic and helpers (see `test/like_service_test.dart`, `test/post_service_test.dart`, and `test/timestamp_format_test.dart`).
- **Integration tests:** Use `fake_cloud_firestore` for realistic Firebase interaction (see `test/like_service_test.dart`).

To run all tests:
```sh
flutter test
```

### Widget Testing Example

Below is a code snippet from the widget tests in `test/home_page_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:car_culture/pages/home_page.dart';

class MockAuthForSignOut extends Fake {
  bool signedOut = false;
  @override
  Future<void> signOut() async {
    signedOut = true;
  }
  @override
  get currentUser => null;
}

testWidgets('HomePage builds and shows title "Car Culture"', (WidgetTester tester) async {
  final mockAuth = MockAuthForSignOut();
  final fakeFirestore = FakeFirebaseFirestore();
  await tester.pumpWidget(
    MaterialApp(
      home: HomePage(auth: mockAuth, firestore: fakeFirestore),
    ),
  );
  expect(find.text('Car Culture'), findsOneWidget);
  expect(find.byIcon(Icons.logout), findsOneWidget);
});

testWidgets('Logout button calls signOut and navigates to /login', (WidgetTester tester) async {
  final mockAuth = MockAuthForSignOut();
  final fakeFirestore = FakeFirebaseFirestore();
  await tester.pumpWidget(
    MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(auth: mockAuth, firestore: fakeFirestore),
        '/login': (context) => const Scaffold(body: Text('Login Screen')),
      },
    ),
  );
  await tester.tap(find.byIcon(Icons.logout));
  await tester.pumpAndSettle();
  expect(mockAuth.signedOut, true);
  expect(find.text('Login Screen'), findsOneWidget);
});
```

---

### Unit Testing Examples

Below are code snippets from the LikeService and PostService unit tests:

```dart
// like_service_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:car_culture/services/like_service.dart';

test('likePost adds user uid to likes', () async {
  await likeService.likePost('post1');
  verify(mockDocRef.update({'likes': FieldValue.arrayUnion(['test_uid'])})).called(1);
});

test('unlikePost removes user uid from likes', () async {
  await likeService.unlikePost('post1');
  verify(mockDocRef.update({'likes': FieldValue.arrayRemove(['test_uid'])})).called(1);
});
```

```dart
// post_service_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:car_culture/services/post_service.dart';

test('createPost adds a post with correct fields', () async {
  final docRef = await postService.createPost('Hello world!');
  expect(docRef, mockDocRef);
  verify(mockPostsCollection.add(argThat(
    allOf(
      containsPair('userId', 'test_uid'),
      containsPair('content', 'Hello world!'),
    ),
  ))).called(1);
});

test('createPost returns null if user is not logged in', () async {
  when(mockAuth.currentUser).thenReturn(null);
  final docRef = await postService.createPost('Should not post');
  expect(docRef, isNull);
  verifyNever(mockPostsCollection.add(any));
});
```

```dart
// timestamp_format_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:car_culture/pages/home_page.dart';

test('formats minutes ago', () {
  final now = DateTime.now();
  final ts = Timestamp.fromDate(now.subtract(const Duration(minutes: 5)));
  expect(_HomePageState.formatTimestamp(ts), contains('minutes ago'));
});

test('formats hours ago', () {
  final now = DateTime.now();
  final ts = Timestamp.fromDate(now.subtract(const Duration(hours: 2)));
  expect(_HomePageState.formatTimestamp(ts), contains('hours ago'));
});

test('formats days ago', () {
  final now = DateTime.now();
  final ts = Timestamp.fromDate(now.subtract(const Duration(days: 3)));
  expect(_HomePageState.formatTimestamp(ts), contains('days ago'));
});
```

---

## 12. History & Credits

- Developed by Lucas Mangos for Mobile Application Development (2025).
- Inspired by social media platforms for car enthusiasts.
- Uses open-source packages: Flutter, Firebase, fake_cloud_firestore, mockito, and more.
- Lamborghini images and logo are used for demonstration and educational purposes only.

This project is for educational purposes. For other use, please contact the author.

---

## 13. Testing Platforms

- All features and tests were verified on both the iOS Simulator and Chrome (Flutter web).
- Screenshots and test results reflect successful operation on both platforms.

### Chrome Simulator

To load images from local files during development and testing on Chrome (Flutter web), I had to run Chrome with web security disabled using the following command:

```sh
/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome --disable-web-security --user-data-dir="/tmp/temporary-chrome-profile"
```

This allowed the app to display images correctly in the Chrome simulator.

#### Chrome Simulator Screenshot

![Chrome Simulator](Screenshots/Chrome%20sim.png)


---



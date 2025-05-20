# Major Project Progress

## Achieved So Far
- User authentication (sign up, login, logout) using Firebase Auth.
- Firestore integration for storing and retrieving posts and stories.
- Home page feed displaying posts in real time, ordered by timestamp.
- Stories feature with horizontal scroll, showing user avatars and usernames.
- Post creation page with caption input and Firestore upload.
- Like functionality: users can like/unlike posts, and like count updates in real time.
- Modularized like and comment logic into separate service files for maintainability.
- Display of post location and like count in the feed, similar to Instagram.
- Basic comment service for adding comments to posts (UI integration planned).
- Custom navigation bar for main app navigation.
- Responsive and modern UI using custom fonts and color scheme.
- Error handling for post creation and authentication.

**Challenges:**
- Ensuring real-time updates for likes and comments.
- Managing Firestore data structure for scalability (e.g., subcollections for comments).
- Handling user authentication state changes smoothly.
- UI consistency across different devices and screen sizes.

## Planned Features
- Integrate comment UI in the feed and post detail pages, allowing users to view and add comments.
- Add image upload functionality to posts (currently only caption and location).
- Implement user profiles with their posts and stats.
- Add search functionality for users and posts.
- Improve error messages and loading indicators throughout the app.
- Add notifications for likes/comments (if time permits).
- Polish UI/UX, including animations and transitions.
- Optimize Firestore queries for performance.

## Out of Scope
- Direct messaging between users (not enough time for secure implementation).
- Advanced analytics/dashboard for users.
- Admin panel for content moderation.
- Multi-language support (focus is on core MVP features).

**Comments:**
Some features are out of scope due to time constraints and the need to focus on a stable, usable MVP. The priority is to finish core social features (posting, liking, commenting, profiles) and ensure a smooth user experience.

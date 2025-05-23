import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:car_culture/components/custom_nav_bar.dart';
import 'package:car_culture/services/like_service.dart';
import 'package:car_culture/components/fade_page_route.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final user = FirebaseAuth.instance.currentUser;

  // Fetch stories from Firestore (only those from the last 24 hours)
  Stream<List<Map<String, dynamic>>> getStoriesStream() {
    final cutoff = DateTime.now().subtract(const Duration(hours: 24));
    return FirebaseFirestore.instance
        .collection('stories')
        .where('timestamp', isGreaterThan: Timestamp.fromDate(cutoff))
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  // Helper: Remove expired stories (older than 24 hours)
  Future<void> removeExpiredStories() async {
    final cutoff = DateTime.now().subtract(const Duration(hours: 24));
    final expired = await FirebaseFirestore.instance
        .collection('stories')
        .where('timestamp', isLessThan: Timestamp.fromDate(cutoff))
        .get();
    for (final doc in expired.docs) {
      await doc.reference.delete();
    }
  }

  // Fetch feed posts from Firestore
  Stream<List<Map<String, dynamic>>> getFeedStream() {
    return FirebaseFirestore.instance
        .collection('posts')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  void signUserOut() async {
    await FirebaseAuth.instance.signOut();
    if (mounted) {
      Navigator.of(context).pushReplacementNamed('/login');
    }
  }

  // Like post: toggle like for current user
  void likePost(String postId, List<String> likes) async {
    final userId = user?.uid;
    if (userId == null) return;
    if (likes.contains(userId)) {
      await LikeService.instance.unlikePost(postId);
    } else {
      await LikeService.instance.likePost(postId);
    }
    setState(() {}); // Refresh UI
  }

  // Comment on post: navigate to comments page (placeholder)
  void commentOnPost(String postId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: const Text('Comments')),
          body: Center(child: Text('Comments for post: $postId')),
        ),
      ),
    );
  }

  // Share post: share post caption and image (if available)
  void sharePost(String postId) async {
    final postRef = FirebaseFirestore.instance.collection('posts').doc(postId);
    final postSnap = await postRef.get();
    final data = postSnap.data();
    if (data == null) return;
    final caption = data['caption'] ?? '';
    final imageUrl = data['imageUrl'] ?? '';
    final shareText = imageUrl.isNotEmpty ? '$caption\n$imageUrl' : caption;
    // TODO: Integrate with share_plus or similar package for real sharing
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Share: $shareText')),
    );
  }

  @override
  void initState() {
    super.initState();
    removeExpiredStories(); // Clean up expired stories on app start
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12.0, top: 6.0, bottom: 6.0),
          child: ClipOval(
            child: Container(
              color: Colors.black.withOpacity(0.7),
              child: Image.asset(
                'lib/images/logo2.png',
                width: 33,
                height: 33,
                fit: BoxFit.fitWidth,
              ),
            ),
          ),
        ),
        centerTitle: true,
        title: const Text(
          'Car Culture',
          style: TextStyle(
            color: Color(0xFFD6B05C),
            fontWeight: FontWeight.bold,
            fontFamily: 'BunkenTechSans',
            fontSize: 28,
            letterSpacing: 1.2,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white70),
            onPressed: signUserOut,
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF181818),
              Color(0xFF232526),
              Color(0xFF181818),
            ],
          ),
        ),
        child: Column(
          children: [
            // Stories bar (like Instagram)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 0),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.85),
                border: const Border(
                  bottom: BorderSide(color: Color(0xFFD6B05C), width: 1.2),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 100,
                      child: StreamBuilder<List<Map<String, dynamic>>>(
                        stream: getStoriesStream(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return const Center(child: CircularProgressIndicator());
                          }
                          final stories = snapshot.data ?? [];
                          return ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: stories.length + 1,
                            separatorBuilder: (_, __) => const SizedBox(width: 16),
                            itemBuilder: (context, index) {
                              if (index == 0) {
                                // Add story button (your story)
                                return GestureDetector(
                                  onTap: () async {
                                    // Open image picker and upload to stories
                                    final picker = ImagePicker();
                                    final picked = await picker.pickImage(source: ImageSource.gallery);
                                    if (picked == null) return;
                                    final user = FirebaseAuth.instance.currentUser;
                                    if (user == null) return;
                                    final userDoc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
                                    String? avatarUrl = userDoc.data()?['profileImageUrl'] as String?;
                                    final username = userDoc.data()?['username'] ?? (user.email?.split('@')[0] ?? 'Spotter');
                                    final ref = FirebaseStorage.instance
                                        .ref()
                                        .child('story_images')
                                        .child('${user.uid}_${DateTime.now().millisecondsSinceEpoch}.jpg');
                                    await ref.putFile(File(picked.path));
                                    final url = await ref.getDownloadURL();
                                    await FirebaseFirestore.instance.collection('stories').add({
                                      'username': username,
                                      'avatarUrl': avatarUrl ?? user.photoURL,
                                      'imageUrl': url,
                                      'timestamp': FieldValue.serverTimestamp(),
                                      'userId': user.uid,
                                    });
                                  },
                                  onLongPress: () async {
                                    // Show your own story if exists
                                    final user = FirebaseAuth.instance.currentUser;
                                    if (user == null) return;
                                    final storySnap = await FirebaseFirestore.instance
                                        .collection('stories')
                                        .where('userId', isEqualTo: user.uid)
                                        .orderBy('timestamp', descending: true)
                                        .limit(1)
                                        .get();
                                    if (storySnap.docs.isNotEmpty) {
                                      final story = storySnap.docs.first.data();
                                      if (context.mounted) {
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (_) => StoryScreen(
                                              imageUrl: story['imageUrl'],
                                              username: story['username'] ?? 'Spotter',
                                              avatarUrl: story['avatarUrl'],
                                              timestamp: (story['timestamp'] as Timestamp?)?.toDate(),
                                            ),
                                          ),
                                        );
                                      }
                                    }
                                  },
                                  child: Column(
                                    children: [
                                      Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              gradient: LinearGradient(
                                                colors: [
                                                  Color(0xFFD6B05C),
                                                  Colors.black,
                                                ],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                              ),
                                            ),
                                            child: const CircleAvatar(
                                              radius: 32,
                                              backgroundColor: Colors.transparent,
                                              child: Icon(Icons.add, color: Colors.black, size: 36),
                                            ),
                                          ),
                                          Positioned(
                                            bottom: 0,
                                            right: 0,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.black,
                                                shape: BoxShape.circle,
                                                border: Border.all(color: Color(0xFFD6B05C), width: 2),
                                              ),
                                              child: const Icon(Icons.add_circle, color: Color(0xFFD6B05C), size: 20),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      SizedBox(
                                        width: 70,
                                        child: Text(
                                          'Your Story',
                                          style: const TextStyle(color: Colors.white70, fontSize: 13, fontFamily: 'BunkenTechSans'),
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }
                              final story = stories[index - 1];
                              return GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(
                                    FadePageRoute(
                                      page: StoryScreen(
                                        imageUrl: story['imageUrl'],
                                        username: story['username'] ?? 'Spotter',
                                        avatarUrl: story['avatarUrl'],
                                        timestamp: (story['timestamp'] as Timestamp?)?.toDate(),
                                      ),
                                    ),
                                  );
                                },
                                child: Column(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(color: Color(0xFFD6B05C), width: 3),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.4),
                                            blurRadius: 8,
                                            offset: const Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: CircleAvatar(
                                        radius: 32,
                                        backgroundColor: const Color(0xFFD6B05C),
                                        backgroundImage: story['avatarUrl'] != null
                                            ? NetworkImage(story['avatarUrl'])
                                            : null,
                                        child: story['avatarUrl'] == null
                                            ? Icon(Icons.directions_car, color: Colors.black, size: 36)
                                            : null,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    SizedBox(
                                      width: 70,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          FutureBuilder<DocumentSnapshot>(
                                            future: FirebaseFirestore.instance.collection('users').doc(story['userId']).get(),
                                            builder: (context, snapshot) {
                                              final userData = snapshot.data?.data() as Map<String, dynamic>?;
                                              final isVerified = userData?['isVerified'] == true || story['isVerified'] == true;
                                              final username = userData?['username'] ?? story['username'] ?? 'Spotter';
                                              return Row(
                                                children: [
                                                  Text(
                                                    username,
                                                    style: const TextStyle(color: Colors.white70, fontSize: 13, fontFamily: 'BunkenTechSans'),
                                                    overflow: TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                    textAlign: TextAlign.center,
                                                  ),
                                                  if (isVerified)
                                                    Padding(
                                                      padding: const EdgeInsets.only(left: 3),
                                                      child: Icon(Icons.verified, color: Color(0xFFD6B05C), size: 15),
                                                    ),
                                                ],
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Divider
            Container(
              width: double.infinity,
              height: 1.5,
              color: Colors.grey[850],
            ),
            // Feed (vertical scroll)
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF232526), Color(0xFF181818)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: StreamBuilder<List<Map<String, dynamic>>>(
                  stream: getFeedStream(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final posts = snapshot.data ?? [];
                    if (posts.isEmpty) {
                      return const Center(
                        child: Text('No posts yet.', style: TextStyle(color: Colors.white54, fontSize: 18)),
                      );
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.only(top: 8, bottom: 8),
                      itemCount: posts.length,
                      itemBuilder: (context, index) {
                        final post = posts[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                          elevation: 4,
                          color: Colors.transparent, // Let the gradient show through
                          child: Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFF181A20), Color(0xFF232526), Color(0xFF181818)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.all(Radius.circular(18)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: const Color(0xFFD6B05C),
                                    backgroundImage: post['avatarUrl'] != null
                                        ? NetworkImage(post['avatarUrl'])
                                        : null,
                                    child: post['avatarUrl'] == null
                                        ? Icon(Icons.person, color: Colors.black)
                                        : null,
                                  ),
                                  title: Row(
                                    children: [
                                      FutureBuilder<DocumentSnapshot>(
                                        future: FirebaseFirestore.instance.collection('users').doc(post['userId']).get(),
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState == ConnectionState.waiting) {
                                            return Row(
                                              children: [
                                                Text(
                                                  post['username'] ?? 'Spotter',
                                                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'BunkenTechSans'),
                                                ),
                                                if (post['isVerified'] == true)
                                                  Padding(
                                                    padding: const EdgeInsets.only(left: 4),
                                                    child: Icon(Icons.verified, color: Color(0xFFD6B05C), size: 18),
                                                  ),
                                              ],
                                            );
                                          }
                                          final userData = snapshot.data?.data() as Map<String, dynamic>?;
                                          final username = userData?['username'] ?? post['username'] ?? 'Spotter';
                                          final isVerified = userData?['isVerified'] == true || post['isVerified'] == true;
                                          return Row(
                                            children: [
                                              Text(
                                                username,
                                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'BunkenTechSans'),
                                              ),
                                              if (isVerified)
                                                Padding(
                                                  padding: const EdgeInsets.only(left: 4),
                                                  child: Icon(Icons.verified, color: Color(0xFFD6B05C), size: 18),
                                                ),
                                            ],
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                  subtitle: Text(
                                    post['timestamp'] != null
                                        ? _formatTimestamp(post['timestamp'])
                                        : '',
                                    style: const TextStyle(color: Colors.white70, fontSize: 12, fontFamily: 'BunkenTechSans'),
                                  ),
                                  trailing: Builder(
                                    builder: (context) {
                                      final isOwner = post['userId'] == user?.uid;
                                      return PopupMenuButton<String>(
                                        icon: const Icon(Icons.more_vert, color: Colors.white70),
                                        onSelected: (value) async {
                                          if (value == 'delete') {
                                            final confirm = await showDialog<bool>(
                                              context: context,
                                              builder: (context) => AlertDialog(
                                                title: const Text('Delete Post'),
                                                content: const Text('Are you sure you want to delete this post?'),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () => Navigator.of(context).pop(false),
                                                    child: const Text('Cancel'),
                                                  ),
                                                  TextButton(
                                                    onPressed: () => Navigator.of(context).pop(true),
                                                    child: const Text('Delete', style: TextStyle(color: Colors.red)),
                                                  ),
                                                ],
                                              ),
                                            );
                                            if (confirm == true) {
                                              await FirebaseFirestore.instance.collection('posts').doc(post['id']).delete();
                                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Post deleted.')));
                                            }
                                          }
                                        },
                                        itemBuilder: (context) => isOwner
                                            ? [
                                                const PopupMenuItem<String>(
                                                  value: 'delete',
                                                  child: Text('Delete Post', style: TextStyle(color: Colors.red)),
                                                ),
                                              ]
                                            : [],
                                      );
                                    },
                                  ),
                                ),
                                // Car image
                                if (post['imageUrl'] != null && post['imageUrl'].toString().isNotEmpty)
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.of(context).push(
                                        FadePageRoute(
                                          page: StoryScreen(
                                            imageUrl: post['imageUrl'],
                                            username: post['username'] ?? 'Spotter',
                                            avatarUrl: post['avatarUrl'],
                                            timestamp: (post['timestamp'] is Timestamp)
                                              ? (post['timestamp'] as Timestamp).toDate()
                                              : null,
                                          ),
                                        ),
                                      );
                                    },
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: AspectRatio(
                                        aspectRatio: 1.2,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Colors.grey[800],
                                            image: DecorationImage(
                                              image: NetworkImage(post['imageUrl']),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                else
                                  AspectRatio(
                                    aspectRatio: 1.2,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.grey[800],
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: const Center(
                                        child: Icon(Icons.directions_car, color: Colors.white24, size: 80),
                                      ),
                                    ),
                                  ),
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        post['caption'] ?? 'Spotted a rare car! #carspotting',
                                        style: const TextStyle(color: Colors.white, fontFamily: 'BunkenTechSans', fontSize: 16),
                                      ),
                                      if (post['location'] != null && post['location'].toString().isNotEmpty)
                                        Padding(
                                          padding: const EdgeInsets.only(top: 4.0),
                                          child: Row(
                                            children: [
                                              const Icon(Icons.location_on, color: Color(0xFFD6B05C), size: 18),
                                              const SizedBox(width: 4),
                                              Flexible(
                                                child: Text(
                                                  post['location'],
                                                  style: const TextStyle(color: Color(0xFFD6B05C), fontFamily: 'BunkenTechSans', fontSize: 13),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      if (post['locationTaken'] != null && post['locationTaken'].toString().isNotEmpty)
                                        Padding(
                                          padding: const EdgeInsets.only(top: 4.0),
                                          child: Row(
                                            children: [
                                              const Icon(Icons.place, color: Color(0xFFD6B05C), size: 18),
                                              const SizedBox(width: 4),
                                              Flexible(
                                                child: Text(
                                                  post['locationTaken'],
                                                  style: const TextStyle(color: Color(0xFFD6B05C), fontFamily: 'BunkenTechSans', fontSize: 13),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
                                  child: Row(
                                    children: [
                                      IconButton(
                                        icon: Icon(
                                          (post['likes'] != null && post['likes'].contains(user?.uid))
                                              ? Icons.favorite
                                              : Icons.favorite_border,
                                          color: (post['likes'] != null && post['likes'].contains(user?.uid))
                                              ? Colors.red
                                              : Colors.white70,
                                          size: 24,
                                        ),
                                        onPressed: () => likePost(post['id'] ?? '', List<String>.from(post['likes'] ?? [])),
                                      ),
                                      // Like count
                                      Text(
                                        (post['likes'] != null && post['likes'] is List)
                                            ? '${post['likes'].length} likes'
                                            : '0 likes',
                                        style: const TextStyle(color: Colors.white70, fontFamily: 'BunkenTechSans', fontSize: 15),
                                      ),
                                      const SizedBox(width: 18),
                                      IconButton(
                                        icon: Icon(Icons.comment_outlined, color: Colors.white70, size: 22),
                                        onPressed: () => commentOnPost(post['id'] ?? ''),
                                      ),
                                      const SizedBox(width: 18),
                                      IconButton(
                                        icon: Icon(Icons.share, color: Colors.white70, size: 22),
                                        onPressed: () => sharePost(post['id'] ?? ''),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ), // closes Card's child Container
                        ); // closes Card
                      },
                    ); // closes ListView.builder
                  },
                ), // closes StreamBuilder
              ), // closes Container (Expanded child)
            ), // closes Expanded
            // Custom Navigation Bar
            CustomNavBar(),
          ], // closes children of Column
        ), // closes Column
      ), // closes Container (body)
    ); // closes Scaffoldr
  }

  // Helper to format Firestore Timestamp
  String _formatTimestamp(dynamic timestamp) {
    if (timestamp is Timestamp) {
      final date = timestamp.toDate();
      final now = DateTime.now();
      final diff = now.difference(date);
      if (diff.inMinutes < 60) {
        return '${diff.inMinutes} minutes ago';
      } else if (diff.inHours < 24) {
        return '${diff.inHours} hours ago';
      } else {
        return '${diff.inDays} days ago';
      }
    }
    return '';
  }
}

class StoryScreen extends StatelessWidget {
  final String imageUrl;
  final String username;
  final String? avatarUrl;
  final DateTime? timestamp;

  const StoryScreen({
    Key? key,
    required this.imageUrl,
    required this.username,
    this.avatarUrl,
    this.timestamp,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          Positioned(
            top: 40,
            left: 16,
            right: 16,
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl!) : null,
                  backgroundColor: const Color(0xFFD6B05C),
                  child: avatarUrl == null
                      ? const Icon(Icons.person, color: Colors.black)
                      : null,
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      username,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    if (timestamp != null)
                      Text(
                        _formatTimestamp(Timestamp.fromDate(timestamp!)),
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: 40,
            right: 16,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTimestamp(Timestamp timestamp) {
    final date = timestamp.toDate();
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes} minutes ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours} hours ago';
    } else {
      return '${diff.inDays} days ago';
    }
  }
}
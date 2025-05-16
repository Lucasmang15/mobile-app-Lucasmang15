import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:car_culture/components/custom_nav_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final user = FirebaseAuth.instance.currentUser;

  // Fetch stories from Firestore
  Stream<List<Map<String, dynamic>>> getStoriesStream() {
    return FirebaseFirestore.instance
        .collection('stories')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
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
  void likePost(String postId) async {
    final userId = user?.uid;
    if (userId == null) return;
    final postRef = FirebaseFirestore.instance.collection('posts').doc(postId);
    final postSnap = await postRef.get();
    final likes = List<String>.from(postSnap.data()?['likes'] ?? []);
    if (likes.contains(userId)) {
      likes.remove(userId);
    } else {
      likes.add(userId);
    }
    await postRef.update({'likes': likes});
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
                width: 44,
                height: 44,
                fit: BoxFit.cover,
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
      body: Column(
        children: [
          // Description bar
          Container(
            width: double.infinity,
            color: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: const Text(
              'Car spotting, recording observations of interesting cars you have seen',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 15,
                fontFamily: 'BunkenTechSans',
              ),
            ),
          ),
          // Stories (horizontal scroll)
          SizedBox(
            height: 90,
            child: StreamBuilder<List<Map<String, dynamic>>>(
              stream: getStoriesStream(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final stories = snapshot.data ?? [];
                return ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  itemCount: stories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final story = stories[index];
                    return Column(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: const Color(0xFFD6B05C),
                          backgroundImage: story['avatarUrl'] != null
                              ? NetworkImage(story['avatarUrl'])
                              : null,
                          child: story['avatarUrl'] == null
                              ? Icon(Icons.directions_car, color: Colors.black, size: 32)
                              : null,
                        ),
                        const SizedBox(height: 6),
                        SizedBox(
                          width: 60, // Adjust width as needed
                          child: Text(
                            story['username'] ?? 'Spotter',
                            style: const TextStyle(color: Colors.white70, fontSize: 12, fontFamily: 'BunkenTechSans'),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
          // Feed (vertical scroll)
          Expanded(
            child: StreamBuilder<List<Map<String, dynamic>>>(
              stream: getFeedStream(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final posts = snapshot.data ?? [];
                return ListView.builder(
                  padding: const EdgeInsets.only(top: 8),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return Card(
                      color: Colors.grey[900],
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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
                            title: Text(
                              post['username'] ?? 'Spotter',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'BunkenTechSans'),
                            ),
                            subtitle: Text(
                              post['timestamp'] != null
                                  ? _formatTimestamp(post['timestamp'])
                                  : '',
                              style: const TextStyle(color: Colors.white70, fontSize: 12, fontFamily: 'BunkenTechSans'),
                            ),
                            trailing: Icon(Icons.more_vert, color: Colors.white70),
                          ),
                          // Car image
                          if (post['imageUrl'] != null)
                            Container(
                              height: 200,
                              decoration: BoxDecoration(
                                color: Colors.grey[800],
                                borderRadius: BorderRadius.circular(12),
                                image: DecorationImage(
                                  image: NetworkImage(post['imageUrl']),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )
                          else
                            Container(
                              height: 200,
                              decoration: BoxDecoration(
                                color: Colors.grey[800],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Center(
                                child: Icon(Icons.directions_car, color: Colors.white24, size: 80),
                              ),
                            ),
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Text(
                              post['caption'] ?? 'Spotted a rare car! #carspotting',
                              style: const TextStyle(color: Colors.white, fontFamily: 'BunkenTechSans'),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4),
                            child: Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.favorite_border, color: Colors.white70, size: 22),
                                  onPressed: () => likePost(post['id'] ?? ''),
                                ),
                                const SizedBox(width: 16),
                                IconButton(
                                  icon: Icon(Icons.comment_outlined, color: Colors.white70, size: 22),
                                  onPressed: () => commentOnPost(post['id'] ?? ''),
                                ),
                                const SizedBox(width: 16),
                                IconButton(
                                  icon: Icon(Icons.share, color: Colors.white70, size: 22),
                                  onPressed: () => sharePost(post['id'] ?? ''),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
          // Custom Navigation Bar
          const CustomNavBar(),
        ],
      ),
    );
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
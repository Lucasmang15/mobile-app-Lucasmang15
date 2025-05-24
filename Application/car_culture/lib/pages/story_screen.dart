import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class StoryScreen extends StatelessWidget {
  final String imageUrl;
  final String username;
  final String? avatarUrl;
  final DateTime? timestamp;
  final bool? isVerified; // Add this line

  const StoryScreen({
    super.key,
    required this.imageUrl,
    required this.username,
    this.avatarUrl,
    this.timestamp,
    this.isVerified, // Add this line
  });

  Future<DocumentSnapshot<Map<String, dynamic>>?> getUserDoc() async {
    QuerySnapshot<Map<String, dynamic>> snap;
    if (avatarUrl != null) {
      snap = await FirebaseFirestore.instance.collection('users').where('profileImageUrl', isEqualTo: avatarUrl).limit(1).get();
    } else {
      snap = await FirebaseFirestore.instance.collection('users').where('username', isEqualTo: username).limit(1).get();
    }
    return snap.docs.isNotEmpty ? snap.docs.first : null;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>?>(
      future: getUserDoc(),
      builder: (context, snapshot) {
        final userData = snapshot.data?.data();
        // Remove unused variable warning
        // Debug print
        // ignore: avoid_print
        print('userData: ' + (userData?.toString() ?? 'null'));
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(child: CircularProgressIndicator(color: Color(0xFFD6B05C))),
          );
        }
        return GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Scaffold(
            backgroundColor: Colors.black,
            body: Stack(
              children: [
                Positioned.fill(
                  child: Hero(
                    tag: imageUrl,
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.cover, // Make the image cover the whole screen
                      width: double.infinity,
                      height: double.infinity,
                      loadingBuilder: (context, child, progress) => progress == null
                          ? child
                          : const Center(child: CircularProgressIndicator()),
                    ),
                  ),
                ),
                SafeArea(
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl!) : null,
                            backgroundColor: const Color(0xFFD6B05C),
                            child: avatarUrl == null ? const Icon(Icons.person, color: Colors.black) : null,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            username,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18, fontFamily: 'BunkenTechSans'),
                          ),
                          // Always show the verified tick for testing
                          if ((userData?['isVerified'] == true) || (isVerified == true))
                            Padding(
                              padding: const EdgeInsets.only(left: 4),
                              child: Icon(Icons.verified, color: Color(0xFFD6B05C), size: 18),
                            ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(Icons.close, color: Colors.white),
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

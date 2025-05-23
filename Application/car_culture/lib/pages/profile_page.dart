import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final user = FirebaseAuth.instance.currentUser;
  String? profileImageUrl;
  bool isLoading = false;
  final TextEditingController _usernameController = TextEditingController();
  bool isVerified = false;

  @override
  void initState() {
    super.initState();
    fetchProfileImage();
    fetchVerificationStatus();
  }

  Future<void> fetchProfileImage() async {
    final doc = await FirebaseFirestore.instance.collection('users').doc(user!.uid).get();
    final data = doc.data();
    setState(() {
      profileImageUrl = data?['profileImageUrl'];
      _usernameController.text = data?['username'] ?? (user!.email?.split('@')[0] ?? 'Spotter');
    });
  }

  Future<void> fetchVerificationStatus() async {
    final doc = await FirebaseFirestore.instance.collection('users').doc(user!.uid).get();
    final data = doc.data();
    setState(() {
      isVerified = data?['isVerified'] == true;
    });
  }

  Future<void> uploadProfilePicture() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    setState(() => isLoading = true);

    final ref = FirebaseStorage.instance
        .ref()
        .child('profile_pictures')
        .child('${user!.uid}.jpg');
    await ref.putFile(File(picked.path));
    final url = await ref.getDownloadURL();

    await FirebaseFirestore.instance.collection('users').doc(user!.uid).set({
      'profileImageUrl': url,
      'email': user!.email,
      'username': _usernameController.text.trim().isNotEmpty ? _usernameController.text.trim() : (user!.email?.split('@')[0] ?? 'Spotter'),
    }, SetOptions(merge: true));

    setState(() {
      profileImageUrl = url;
      isLoading = false;
    });
  }

  Future<void> updateUsername() async {
    final username = _usernameController.text.trim();
    if (username.isEmpty) return;
    setState(() => isLoading = true);
    await FirebaseFirestore.instance.collection('users').doc(user!.uid).set({
      'username': username,
    }, SetOptions(merge: true));
    // Update all posts by this user
    final posts = await FirebaseFirestore.instance.collection('posts').where('id', isGreaterThan: '').get();
    for (final doc in posts.docs) {
      if (doc.data()['email'] == user!.email) {
        await doc.reference.update({'username': username});
      }
    }
    // Update all stories by this user
    final stories = await FirebaseFirestore.instance.collection('stories').where('userId', isEqualTo: user!.uid).get();
    for (final doc in stories.docs) {
      await doc.reference.update({'username': username});
    }
    setState(() => isLoading = false);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Username updated!')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFFD6B05C)),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        centerTitle: true,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Color(0xFFD6B05C),
            fontWeight: FontWeight.bold,
            fontFamily: 'BunkenTechSans',
            fontSize: 28,
            letterSpacing: 1.2,
          ),
        ),
      ),
      body: Stack(
        children: [
          // Backgrround gradient overlay (moved below profile image)
          Container(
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
          ),
          // Faded profile image as fullscreen background (expanded, darker)
          if (profileImageUrl != null)
            Opacity(
              opacity: 0.05, // Lowered opacity for more darkness, barely visible
              child: SizedBox.expand(
                child: Image.network(
                  profileImageUrl!,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                ),
              ),
            ),
          Column(
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Card(
                      elevation: 12,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                      color: Colors.black.withOpacity(0.85),
                      margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 32),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Profile picture with gold ring, glow, and edit overlay
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                // Gold ring
                                Container(
                                  width: 136,
                                  height: 136,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Color(0xFFD6B05C),
                                      width: 6,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color(0xFFD6B05C).withOpacity(0.4),
                                        blurRadius: 24,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                ),
                                // Profile image
                                profileImageUrl != null
                                    ? CircleAvatar(
                                        radius: 60,
                                        backgroundImage: NetworkImage(profileImageUrl!),
                                      )
                                    : const CircleAvatar(
                                        radius: 60,
                                        child: Icon(Icons.person, size: 60, color: Colors.white70),
                                        backgroundColor: Color(0xFF232526),
                                      ),
                                // Edit overlay (pencil icon)
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: GestureDetector(
                                    onTap: isLoading ? null : uploadProfilePicture,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Color(0xFFD6B05C),
                                        shape: BoxShape.circle,
                                        border: Border.all(color: Colors.black, width: 2),
                                      ),
                                      padding: const EdgeInsets.all(7),
                                      child: const Icon(Icons.edit, color: Colors.black, size: 22),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            // Username row with edit and verified
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Text(
                                    _usernameController.text,
                                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white, fontFamily: 'BunkenTechSans', letterSpacing: 1.1),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.edit, color: Color(0xFFD6B05C), size: 22),
                                  onPressed: isLoading
                                      ? null
                                      : () async {
                                          await showDialog(
                                            context: context,
                                            builder: (context) => AlertDialog(
                                              backgroundColor: Colors.grey[900],
                                              title: const Text('Edit Username', style: TextStyle(color: Color(0xFFD6B05C))),
                                              content: TextField(
                                                controller: _usernameController,
                                                style: const TextStyle(color: Colors.white),
                                                decoration: const InputDecoration(labelText: 'Username', labelStyle: TextStyle(color: Colors.white70)),
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () => Navigator.of(context).pop(),
                                                  child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
                                                ),
                                                TextButton(
                                                  onPressed: () async {
                                                    await updateUsername();
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: const Text('Save', style: TextStyle(color: Color(0xFFD6B05C))),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                ),
                                if (isVerified)
                                  const Padding(
                                    padding: EdgeInsets.only(left: 4),
                                    child: Icon(Icons.verified, color: Color(0xFFD6B05C), size: 22),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            // Email
                            Text(
                              user?.email ?? '',
                              style: const TextStyle(fontSize: 16, color: Colors.white70, fontFamily: 'BunkenTechSans'),
                            ),
                            const SizedBox(height: 24),
                            // Loading indicator
                            if (isLoading)
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 10),
                                child: CircularProgressIndicator(color: Color(0xFFD6B05C)),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
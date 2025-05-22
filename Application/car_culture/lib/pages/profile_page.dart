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

  @override
  void initState() {
    super.initState();
    fetchProfileImage();
  }

  Future<void> fetchProfileImage() async {
    final doc = await FirebaseFirestore.instance.collection('users').doc(user!.uid).get();
    final data = doc.data();
    setState(() {
      profileImageUrl = data?['profileImageUrl'];
      _usernameController.text = data?['username'] ?? (user!.email?.split('@')[0] ?? 'Spotter');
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
      body: Column(
        children: [
          // Description bar
          Container(
            width: double.infinity,
            color: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: const Text(
              'View and update your profile information',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 15,
                fontFamily: 'BunkenTechSans',
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  color: Colors.grey[900],
                  margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Color(0xFFD6B05C), width: 4),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: profileImageUrl != null
                              ? CircleAvatar(
                                  radius: 60,
                                  backgroundImage: NetworkImage(profileImageUrl!),
                                )
                              : const CircleAvatar(
                                  radius: 60,
                                  child: Icon(Icons.person, size: 60, color: Colors.white70),
                                  backgroundColor: Color(0xFF232526),
                                ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: 240,
                          child: TextField(
                            controller: _usernameController,
                            decoration: InputDecoration(
                              labelText: 'Username',
                              labelStyle: const TextStyle(color: Color(0xFFD6B05C), fontFamily: 'BunkenTechSans'),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: Color(0xFFD6B05C)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: Color(0xFFD6B05C)),
                              ),
                              filled: true,
                              fillColor: Colors.grey[850],
                            ),
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.white, fontFamily: 'BunkenTechSans'),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: 180,
                          child: ElevatedButton(
                            onPressed: isLoading ? null : updateUsername,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFD6B05C),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: isLoading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black),
                                  )
                                : const Text('Update Username', style: TextStyle(fontSize: 16, color: Colors.black, fontFamily: 'BunkenTechSans')),
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: 180,
                          child: OutlinedButton(
                            onPressed: isLoading ? null : uploadProfilePicture,
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xFFD6B05C), width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 18),
                            ),
                            child: const Text('Upload Profile Picture', style: TextStyle(fontSize: 16, color: Color(0xFFD6B05C), fontFamily: 'BunkenTechSans')),
                          ),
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
    );
  }
}
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final TextEditingController _captionController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  bool _isLoading = false;
  String? _error;
  File? _selectedImage;
  bool _addToStory = false;

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source, imageQuality: 85);
    if (picked != null) {
      setState(() {
        _selectedImage = File(picked.path);
      });
    }
  }

  Future<String?> _uploadImage(File imageFile, String postId) async {
    try {
      final ref = FirebaseStorage.instance
          .ref()
          .child('post_images')
          .child('$postId.jpg');
      await ref.putFile(imageFile);
      return await ref.getDownloadURL();
    } catch (e) {
      setState(() {
        _error = 'Image upload failed.';
      });
      return null;
    }
  }

  Future<void> _submitPost() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    // Show modal loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: Color(0xFFD6B05C)),
      ),
    );
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      Navigator.of(context, rootNavigator: true).pop(); // Dismiss loading
      setState(() {
        _isLoading = false;
        _error = 'User not logged in.';
      });
      return;
    }
    if (_selectedImage == null) {
      Navigator.of(context, rootNavigator: true).pop(); // Dismiss loading
      setState(() {
        _isLoading = false;
        _error = 'Please select a photo to post.';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a photo to post.')),
      );
      return;
    }
    try {
      // Fetch username from Firestore
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      final username = userDoc.data()?['username'] ?? (user.email?.split('@')[0] ?? 'Spotter');
      String? avatarUrl = userDoc.data()?['profileImageUrl'] as String?;
      final docRef = await FirebaseFirestore.instance.collection('posts').add({
        'username': username,
        'avatarUrl': avatarUrl ?? user.photoURL,
        'caption': _captionController.text.trim(),
        'locationTaken': _locationController.text.trim(),
        'timestamp': FieldValue.serverTimestamp(),
        'likes': <String>[],
        'imageUrl': '', // Placeholder, will update after upload
        'id': '', // Will update after creation
        'addToStory': _addToStory, // New field for story
        'userId': user.uid,
        'email': user.email,
      });

      String? imageUrl;
      if (_selectedImage != null) {
        imageUrl = await _uploadImage(_selectedImage!, docRef.id);
      }

      await docRef.update({
        'id': docRef.id,
        'imageUrl': imageUrl ?? '',
      });

      // If add to story is checked, also upload to stories
      if (_addToStory && imageUrl != null) {
        await FirebaseFirestore.instance.collection('stories').add({
          'username': username,
          'avatarUrl': avatarUrl ?? user.photoURL,
          'imageUrl': imageUrl,
          'timestamp': FieldValue.serverTimestamp(),
          'userId': user.uid,
        });
      }

      if (mounted) {
        Navigator.of(context, rootNavigator: true).pop(); // Dismiss loading
        Navigator.of(context).pop();
      }
    } catch (e) {
      Navigator.of(context, rootNavigator: true).pop(); // Dismiss loading
      setState(() {
        _error = 'Failed to create post.';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFFD6B05C)),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        centerTitle: true,
        title: const Text(
          'Create Post',
          style: TextStyle(
            color: Color(0xFFD6B05C),
            fontWeight: FontWeight.bold,
            fontFamily: 'BunkenTechSans',
            fontSize: 28,
            letterSpacing: 1.2,
          ),
        ),
      ),
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Caption',
                style: TextStyle(color: Color(0xFFD6B05C), fontSize: 18, fontFamily: 'BunkenTechSans'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _captionController,
                maxLines: 3,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[900],
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  hintText: 'What did you spot?',
                  hintStyle: const TextStyle(color: Color.fromARGB(97, 255, 255, 255)),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Location Taken',
                style: TextStyle(color: Color(0xFFD6B05C), fontSize: 18, fontFamily: 'BunkenTechSans'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _locationController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[900],
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  hintText: 'Where was this photo taken?',
                  hintStyle: const TextStyle(color: Color.fromARGB(97, 255, 255, 255)),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  ElevatedButton.icon(
                    onPressed: _isLoading ? null : () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo),
                    label: const Text('Gallery'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD6B05C),
                      foregroundColor: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton.icon(
                    onPressed: _isLoading ? null : () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Camera'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD6B05C),
                      foregroundColor: Colors.black,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              if (_selectedImage != null)
                Container(
                  height: 180,
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFD6B05C)),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(_selectedImage!, fit: BoxFit.cover, width: double.infinity),
                  ),
                ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Checkbox(
                    value: _addToStory,
                    onChanged: (val) {
                      setState(() {
                        _addToStory = val ?? false;
                      });
                    },
                    activeColor: const Color(0xFFD6B05C),
                  ),
                  const Text('Add to Story', style: TextStyle(color: Color(0xFFD6B05C), fontFamily: 'BunkenTechSans', fontSize: 16)),
                ],
              ),
              if (_error != null)
                Text(_error!, style: const TextStyle(color: Colors.red)),
              ElevatedButton(
                onPressed: _isLoading ? null : _submitPost,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD6B05C),
                  foregroundColor: Colors.black,
                  textStyle: const TextStyle(fontFamily: 'BunkenTechSans', fontWeight: FontWeight.bold),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: _isLoading
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black))
                    : const Text('Post'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _captionController.dispose();
    _locationController.dispose();
    super.dispose();
  }
}

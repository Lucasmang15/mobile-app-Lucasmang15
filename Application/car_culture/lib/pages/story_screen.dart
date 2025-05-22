import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class StoryScreen extends StatelessWidget {
  final String imageUrl;
  final String username;
  final String? avatarUrl;
  final DateTime? timestamp;

  const StoryScreen({
    super.key,
    required this.imageUrl,
    required this.username,
    this.avatarUrl,
    this.timestamp,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Center(
              child: Hero(
                tag: imageUrl,
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  width: double.infinity,
                  height: double.infinity,
                  loadingBuilder: (context, child, progress) => progress == null
                      ? child
                      : const Center(child: CircularProgressIndicator()),
                ),
              ),
            ),
            SafeArea(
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
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

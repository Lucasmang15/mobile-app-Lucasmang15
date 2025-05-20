import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CommentService {
  static Future<void> addComment(String postId, String comment) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    await FirebaseFirestore.instance
        .collection('posts')
        .doc(postId)
        .collection('comments')
        .add({
      'userId': user.uid,
      'username': user.displayName ?? 'Spotter',
      'comment': comment,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}

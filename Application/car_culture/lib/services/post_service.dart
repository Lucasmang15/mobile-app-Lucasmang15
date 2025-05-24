import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PostService {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  PostService({FirebaseFirestore? firestore, FirebaseAuth? auth})
      : firestore = firestore ?? FirebaseFirestore.instance,
        auth = auth ?? FirebaseAuth.instance;

  Future<DocumentReference<Map<String, dynamic>>?> createPost(String content) async {
    final user = auth.currentUser;
    if (user == null) return null;
    return await firestore.collection('posts').add({
      'userId': user.uid,
      'content': content,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}

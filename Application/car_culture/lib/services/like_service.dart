import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LikeService {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  static final LikeService instance = LikeService();
  LikeService({FirebaseFirestore? firestore, FirebaseAuth? auth})
      : firestore = firestore ?? FirebaseFirestore.instance,
        auth = auth ?? FirebaseAuth.instance;

  Future<void> likePost(String postId) async {
    final user = auth.currentUser;
    if (user == null) return;
    await firestore.collection('posts').doc(postId).update({
      'likes': FieldValue.arrayUnion([user.uid]),
    });
  }

  Future<void> unlikePost(String postId) async {
    final user = auth.currentUser;
    if (user == null) return;
    await firestore.collection('posts').doc(postId).update({
      'likes': FieldValue.arrayRemove([user.uid]),
    });
  }
}

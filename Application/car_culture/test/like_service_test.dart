import 'package:flutter_test/flutter_test.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:car_culture/services/like_service.dart';

class FakeUser extends Fake implements User {
  @override
  final String uid;
  FakeUser(this.uid);
}

class FakeAuth extends Fake implements FirebaseAuth {
  final User? _user;
  FakeAuth(this._user);
  @override
  User? get currentUser => _user;
}

void main() {
  group('LikeService integration (fake_cloud_firestore)', () {
    test('likePost and unlikePost update Firestore likes array', () async {
      final firestore = FakeFirebaseFirestore();
      final user = FakeUser('user123');
      final auth = FakeAuth(user);
      final likeService = LikeService(firestore: firestore, auth: auth);
      await firestore.collection('posts').doc('post1').set({'likes': []});
      await likeService.likePost('post1');
      var post = await firestore.collection('posts').doc('post1').get();
      expect(post['likes'], contains('user123'));
      await likeService.unlikePost('post1');
      post = await firestore.collection('posts').doc('post1').get();
      expect(post['likes'], isNot(contains('user123')));
    });
  });
}

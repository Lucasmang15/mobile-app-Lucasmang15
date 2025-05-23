import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:car_culture/services/like_service.dart';
import 'like_service_test.mocks.dart';

void main() {
  group('LikeService', () {
    late MockFirebaseFirestore mockFirestore;
    late MockCollectionReference<Map<String, dynamic>> mockCollection;
    late MockDocumentReference<Map<String, dynamic>> mockDocRef;
    late MockFirebaseAuth mockAuth;
    late MockUser mockUser;
    late LikeService likeService;

    setUp(() {
      mockFirestore = MockFirebaseFirestore();
      mockCollection = MockCollectionReference<Map<String, dynamic>>();
      mockDocRef = MockDocumentReference<Map<String, dynamic>>();
      mockAuth = MockFirebaseAuth();
      mockUser = MockUser();
      likeService = LikeService(firestore: mockFirestore, auth: mockAuth);
      when(mockFirestore.collection('posts')).thenReturn(mockCollection);
      when(mockCollection.doc(any)).thenReturn(mockDocRef);
      when(mockAuth.currentUser).thenReturn(mockUser);
      when(mockUser.uid).thenReturn('testUserId');
      when(mockDocRef.update(any)).thenAnswer((_) async => Future.value());
    });

    test('likePost calls update with arrayUnion', () async {
      await likeService.likePost('testPostId');
      verify(mockDocRef.update(argThat(containsPair('likes', FieldValue.arrayUnion(['testUserId']))))).called(1);
    });

    test('unlikePost calls update with arrayRemove', () async {
      await likeService.unlikePost('testPostId');
      verify(mockDocRef.update(argThat(containsPair('likes', FieldValue.arrayRemove(['testUserId']))))).called(1);
    });
  });
}

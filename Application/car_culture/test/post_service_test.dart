import 'package:flutter_test/flutter_test.dart';
import 'package:car_culture/services/post_service.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'post_service_test.mocks.dart';

@GenerateMocks([
  FirebaseFirestore,
  FirebaseAuth,
  User,
  CollectionReference,
  DocumentReference,
])
void main() {
  group('PostService', () {
    late MockFirebaseFirestore mockFirestore;
    late MockFirebaseAuth mockAuth;
    late PostService postService;
    late MockUser mockUser;
    late MockCollectionReference<Map<String, dynamic>> mockPostsCollection;
    late MockDocumentReference<Map<String, dynamic>> mockDocRef;

    setUp(() {
      mockFirestore = MockFirebaseFirestore();
      mockAuth = MockFirebaseAuth();
      postService = PostService(firestore: mockFirestore, auth: mockAuth);
      mockUser = MockUser();
      when(mockUser.uid).thenReturn('test_uid');
      mockPostsCollection = MockCollectionReference<Map<String, dynamic>>();
      mockDocRef = MockDocumentReference<Map<String, dynamic>>();
      when(mockAuth.currentUser).thenReturn(mockUser);
      when(mockFirestore.collection('posts')).thenReturn(mockPostsCollection);
      when(mockPostsCollection.add(any)).thenAnswer((invocation) async => mockDocRef);
    });

    test('createPost adds a post with correct fields', () async {
      final docRef = await postService.createPost('Hello world!');
      expect(docRef, mockDocRef);
      verify(mockPostsCollection.add(argThat(
        allOf(
          containsPair('userId', 'test_uid'),
          containsPair('content', 'Hello world!'),
        ),
      ))).called(1);
    });

    test('createPost returns null if user is not logged in', () async {
      when(mockAuth.currentUser).thenReturn(null);
      final docRef = await postService.createPost('Should not post');
      expect(docRef, isNull);
      verifyNever(mockPostsCollection.add(any));
    });
  });
}

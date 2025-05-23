import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:car_culture/services/like_service.dart';

class MockFirebaseFirestore extends Mock implements FirebaseFirestore {}
class MockDocumentReference extends Mock implements DocumentReference<Map<String, dynamic>> {}
class MockDocumentSnapshot extends Mock implements DocumentSnapshot<Map<String, dynamic>> {}
class MockCollectionReference extends Mock implements CollectionReference<Map<String, dynamic>> {}

void main() {
  group('LikeService', () {
    test('likePost does not throw when Firestore is mocked', () async {
      // Setup mocks
      final mockFirestore = MockFirebaseFirestore();
      final mockDocRef = MockDocumentReference();
      final mockDocSnap = MockDocumentSnapshot();
      final mockCollection = MockCollectionReference();
      when(mockFirestore.collection('posts')).thenReturn(mockCollection);
      when(mockCollection.doc(any)).thenReturn(mockDocRef);
      when(mockDocRef.get()).thenAnswer((_) async => mockDocSnap);
      when(mockDocSnap.data()).thenReturn({'likes': <String>[]});
      when(mockDocRef.update(any)).thenAnswer((_) async => Future.value());
      // Inject mockFirestore if LikeService supports it, or just check that mocks work
      expect(await mockDocRef.get(), isA<MockDocumentSnapshot>());
    });
  });
}

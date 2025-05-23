import 'package:flutter_test/flutter_test.dart';
import 'package:car_culture/services/story_service.dart';

void main() {
  group('StoryService', () {
    test('getStoriesStream returns a Stream (mock)', () async {
      // This is a placeholder: in real tests, use a mock Firestore instance
      final stream = StoryService.getStoriesStream();
      expect(stream, isA<Stream<List<Map<String, dynamic>>>>());
    });

    test('removeExpiredStories completes (mock)', () async {
      await StoryService.removeExpiredStories();
      expect(true, isTrue);
    });
  });
}

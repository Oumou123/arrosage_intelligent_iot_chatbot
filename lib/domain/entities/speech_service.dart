abstract class SpeechService {
  Future<void> speak({
    required String text,
    required String language, // 'fr' | 'wo'
  });
}

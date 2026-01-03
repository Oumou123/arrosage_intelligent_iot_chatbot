import 'package:flutter_tts/flutter_tts.dart';
import '../../domain/entities/speech_service.dart';

class FlutterSpeechService implements SpeechService {
  final FlutterTts _tts = FlutterTts();


  FlutterSpeechService() {
    _tts.setSpeechRate(0.45);
    _tts.setVolume(1.0);
    _tts.setPitch(1.0);
  }

  Future<void> speakFrench(String text) async {
    await _tts.setLanguage("fr-FR");
    await _tts.speak(text);
  }

  Future<void> speakWolof(String text) async {
    // Wolof non natif → fallback réaliste
    await _tts.setLanguage("fr-FR");
    await _tts.speak(text);
  }

  @override
  Future<void> speak({
    required String text,
    required String language}) async {
    if (language == 'fr') {
      await speakFrench(text);
    }
    else if (language == 'wo') {
      await speakWolof(text);
    }
  }
}
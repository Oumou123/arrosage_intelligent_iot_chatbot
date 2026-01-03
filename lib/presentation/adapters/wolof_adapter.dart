import 'language_adapter.dart';

class WolofAdapter implements LanguageAdapter {
  @override
  Future<String> translate(String text) async {
    // Version simple, volontairement
    return "🗣️ (Wolof)\n$text";
  }
}

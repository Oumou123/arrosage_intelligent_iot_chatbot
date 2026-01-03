import 'language_adapter.dart';

class FrenchAdapter implements LanguageAdapter {
  @override
  Future<String> translate(String text) async {
    return text;
  }
}


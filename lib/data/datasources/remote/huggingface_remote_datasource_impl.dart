import 'dart:convert';

import 'package:http/http.dart' as http;

import 'huggingface_remote_datasource.dart';

class HuggingFaceRemoteDatasourceImpl
    implements HuggingFaceRemoteDatasource {

  static const _apiKey = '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';

  static const _woToFrUrl =
      'https://api-inference.huggingface.co/models/galsenai/wolofToFrenchTranslator_nllb';

  static const _ttsFrUrl =
      'https://api-inference.huggingface.co/models/facebook/mms-tts-fra';

  static const _ttsWoUrl =
      'https://api-inference.huggingface.co/models/facebook/mms-tts-wol';

  @override
  Future<String> translateWoToFr(String text) async {
    final response = await http.post(
      Uri.parse(_woToFrUrl),
      headers: {
        'Authorization': 'Bearer $_apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'inputs': text}),
    );

    final data = jsonDecode(response.body);
    return data[0]['translation_text'];
  }

  @override
  Future<String> translateFrToWo(String text) async {
    return text; // placeholder
  }

  Future<List<int>> textToSpeech({
    required String text,
    required String language,
  }) async {
    final url = language == 'wo' ? _ttsWoUrl : _ttsFrUrl;

    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Authorization': 'Bearer $_apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'inputs': text}),
    );

    if (response.statusCode != 200) {
      throw Exception('TTS failed');
    }

    return response.bodyBytes; // 🔥 audio bytes
  }

  @override
  Future<void> speakFrench(String text) {

    // TODO: implement speakFrench
    throw UnimplementedError();
  }

  @override
  Future<void> speakWolof(String text) {
    // TODO: implement speakWolof
    throw UnimplementedError();
  }
}

import 'package:smart_farmings/domain/usecases/ask_chatbot.dart';

import '../../domain/entities/chat_context.dart';
import '../../domain/entities/speech_service.dart';

class ChatbotController {
  // 🔌 Injection manuelle (simple, claire, propre)
  final AskChatbot askChatbot;
  final SpeechService speechService;


  ChatbotController({
    required this.askChatbot,
    required this.speechService,
  });



  /// Point d’entrée unique pour le chatbot
  Future<String> ask({
    required String question,
    required ChatbotContext context,
  }) async {
    final response = await askChatbot.execute(
      question: question,
      context: context,
    );


    // 🔊 Réponse vocale automatique
    await speechService.speak(
      text: response,
      language: context.language == 'wo' ? 'wo' : 'fr',
    );

    return response;
  }

  Future<dynamic> recordAndTranscribe() async {}

  Future<void> speak(String response) async {}
}

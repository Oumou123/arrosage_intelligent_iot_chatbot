import 'package:smart_farmings/domain/entities/chat_context.dart';

class ChatbotResponse {
  final String text;
  final String language; // 'fr' | 'wo'
  final bool WateringDecision;
  final ChatbotContext context;


  const ChatbotResponse({
    required this.text,
    required this.language,
    required this.WateringDecision,
    required this.context,
  });

}

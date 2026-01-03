import '../entities/chat_context.dart';
import '../entities/chatbot_response.dart';

abstract class ChatbotRepository {
  Future<ChatbotResponse> ask({
    required String question,
    required ChatbotContext context,
  });
}

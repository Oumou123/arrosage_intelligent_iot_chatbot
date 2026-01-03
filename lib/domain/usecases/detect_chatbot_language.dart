import '../entities/chatbot_language.dart';

class DetectChatbotLanguage {
  ChatbotLanguage execute(String message) {
    final lower = message.toLowerCase();

    // Wolof basique (volontairement simple)
    if (lower.contains("ndank") ||
        lower.contains("suuf") ||
        lower.contains("ndox") ||
        lower.contains("mbay") ||
        lower.contains("tëdd")) {
      return ChatbotLanguage.wolof;
    }

    return ChatbotLanguage.french;
  }
}

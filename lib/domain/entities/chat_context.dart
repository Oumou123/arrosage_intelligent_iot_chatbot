import 'chatbot_language.dart';
import 'chatbot_voice.dart';

class ChatbotContext {
  final double humidity;
  final double temperature;
  final bool isWatering;
  final ChatbotLanguage language;
  final ChatbotVoice voiceEnable;


  ChatbotContext({
    required this.humidity,
    required this.temperature,
    required this.isWatering,
    required this.language,
    required this.voiceEnable, required climate,
  });

  get climate => null;

  ChatbotContext copyWith({
    double? humidity,
    double? temperature,
    bool? isWatering,
    ChatbotLanguage? language,
    ChatbotVoice? voiceEnable,
  }) {
    return ChatbotContext(
      humidity: humidity ?? this.humidity,
      temperature: temperature ?? this.temperature,
      isWatering: isWatering ?? this.isWatering,
      language: language ?? this.language,
      voiceEnable: voiceEnable ?? this.voiceEnable,
      climate: climate ?? this.climate,
    );
  }

  static ChatbotContext initial() {
    return ChatbotContext(
      humidity: 0.0,
      temperature: 0.0,
      isWatering: false,
      language: ChatbotLanguage.french,
      voiceEnable: ChatbotVoice.enabled,
      climate: null,
    );
  }
}

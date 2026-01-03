import '../entities/chat_context.dart';

class AgriculturalDecision {
  final bool shouldWater;
  final String explanation;

  AgriculturalDecision({
    required this.shouldWater,
    required this.explanation,
  });
}

abstract class GetAgriculturalDecision {
  Future<AgriculturalDecision> execute(ChatbotContext context);
}

import '../../domain/entities/chat_context.dart';
import '../../domain/entities/chatbot_response.dart';
import '../../domain/repositories/chatbot_repository.dart';
import '../../domain/usecases/get_agricultural_decision.dart';
import '../datasources/remote/huggingface_remote_datasource.dart';

class ChatbotRepositoryImpl implements ChatbotRepository {
  final HuggingFaceRemoteDatasource hf;
  final GetAgriculturalDecision decisionEngine;

  ChatbotRepositoryImpl(this.hf, this.decisionEngine);

  @override
  Future<ChatbotResponse> ask({
    required String question,
    required ChatbotContext context,
  }) async {
    final decision = await decisionEngine.execute(context);

    final answerFr = decision.explanation;

    final finalText = context.language == 'wo'
        ? await hf.translateFrToWo(answerFr)
        : answerFr;

    return ChatbotResponse(
      text: finalText,
      language: context.language == 'wo' ? 'wo' : 'fr',
      WateringDecision: decision.shouldWater,
      context: context,
    );
  }
}

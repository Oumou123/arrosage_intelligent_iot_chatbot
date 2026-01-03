import '../entities/chat_context.dart';
import '../entities/climate.dart';
import 'get_agricultural_advice.dart';
import 'manage_automatic_watering.dart';

class AskChatbot {
  final GetAgriculturalAdvice getAdvice;
  final ManageAutomaticWatering manageWatering;

  AskChatbot({
    required this.getAdvice,
    required this.manageWatering,
  });

  Future<String> execute({
    required String question,
    required ChatbotContext context,
  }) async {
    final lower = question.toLowerCase();

    // 🌱 CAS 1 : Arrosage / eau
    if (lower.contains("arroser") || lower.contains("eau")) {
      await manageWatering.execute();
      return
        "J’ai analysé l’humidité du sol.\n"
            "La décision d’arrosage a été prise automatiquement "
            "selon les seuils définis pour protéger ton sol.";
    }

    // 🌾 CAS 2 : Méthodes agricoles
    if (lower.contains("climat")) {
      final climate = context.climate ?? ClimateType.tempere;

      final methods = await getAdvice.execute(climate: climate);

      if (methods.isEmpty) {
        return "Je n’ai trouvé aucune méthode adaptée à ce climat.";
      }

      return methods.map((m) =>
      "• ${m.name}\n${m.description}"
      ).join("\n\n");
    }

    // ❓ CAS PAR DÉFAUT
    return
      "Je peux t’aider pour :\n"
          "- les méthodes agricoles\n"
          "- l’arrosage\n"
          "- l’adaptation au climat";
  }
}

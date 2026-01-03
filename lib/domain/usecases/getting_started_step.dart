import '../entities/climate.dart';
import '../entities/farming_method.dart';
import '../entities/getting_started_step.dart';

class GetGettingStartedSteps {
  List<GettingStartedStep> execute({
    required FarmingMethod method,
    required double availableSurface,
    required ClimateType climate,
    required FarmingLevel userLevel,
  }) {
    final steps = <GettingStartedStep>[];

    if (method.name == "Culture bio-intensive") {
      steps.add(
        GettingStartedStep(
          order: 1,
          title: "Analyser le sol",
          description:
          "Tester la fertilité et la structure du sol avant toute plantation.",
        ),
      );

      if (availableSurface < 50) {
        steps.add(
          GettingStartedStep(
            order: 2,
            title: "Optimiser l’espace",
            description:
            "Utiliser des planches permanentes pour maximiser le rendement.",
          ),
        );
      }

      if (userLevel == FarmingLevel.debutant) {
        steps.add(
          GettingStartedStep(
            order: 3,
            title: "Commencer petit",
            description:
            "Limiter le nombre de cultures pour maîtriser les bases.",
          ),
        );
      }
    }

    return steps;
  }
}

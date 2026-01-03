import 'climate.dart';
import 'getting_started_step.dart';



enum FarmingLevel { debutant, intermediaire, avance }
enum FarmingEnvironment { urbain, rural, periurbain }

class FarmingMethod {
  final String name;
  final String description;

  // 🔥 NOUVEAUX ATTRIBUTS MÉTIERS
  final ClimateType climate;
  final FarmingLevel level;
  final FarmingEnvironment environment;

  final double minSurface; // en m²
  final String estimatedYield; // ex: "Élevé", "Moyen", "Faible"

  final List<String> advantages;
  final List<String> constraints;
  final List<String> examples;
  final List<GettingStartedStep> steps; // fermes, agriculteurs connus


  const FarmingMethod({
    required this.name,
    required this.description,
    required this.climate,
    required this.level,
    required this.environment,
    required this.minSurface,
    required this.estimatedYield,
    required this.advantages,
    required this.constraints,
    required this.examples,
    required this.steps,
  });
}

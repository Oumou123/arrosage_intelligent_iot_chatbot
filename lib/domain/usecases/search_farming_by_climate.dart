import '../entities/farming_method.dart';
import '../entities/climate.dart';
import '../repositories/farming_method_repository.dart';

class SearchFarmingByClimate {
  final FarmingMethodRepository repository;

  SearchFarmingByClimate(this.repository);

  Future<List<FarmingMethod>> execute({
    required ClimateType climate,
    FarmingLevel? level,
    FarmingEnvironment? environment,
  }) async {
    final methods = await repository.getAllMethods();

    return methods.where((method) {
      final climateMatch = method.climate == climate;
      final levelMatch = level == null || method.level == level;
      final environmentMatch =
          environment == null || method.environment == environment;

      return climateMatch && levelMatch && environmentMatch;
    }).toList();
  }
}

import '../entities/climate.dart';
import '../entities/farming_method.dart';
import '../repositories/farming_method_repository.dart';

class GetAgriculturalAdvice {
  final FarmingMethodRepository repository;

  GetAgriculturalAdvice(this.repository);

  Future<List<FarmingMethod>> execute({
    ClimateType? climate,
    FarmingLevel? level,
    FarmingEnvironment? environment,
  }) async {
    final methods = await repository.getAllMethods();

    return methods.where((method) {
      if (climate != null && method.climate != climate) return false;
      if (level != null && method.level != level) return false;
      if (environment != null && method.environment != environment) return false;
      return true;
    }).toList();
  }
}

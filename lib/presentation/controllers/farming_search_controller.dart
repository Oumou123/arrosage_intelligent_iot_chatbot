import '../../domain/entities/climate.dart';
import '../../domain/entities/farming_method.dart';
import '../../domain/usecases/search_farming_by_climate.dart';

class FarmingSearchController {
  final SearchFarmingByClimate searchUseCase;

  List<FarmingMethod> results = [];
  bool isLoading = false;
  String? error;

  FarmingSearchController(this.searchUseCase);

  Future<void> searchByClimate(ClimateType climate) async {
    isLoading = true;
    error = null;

    try {
      results = await searchUseCase.execute(
        climate: climate, // 🔥 PARAMÈTRE NOMMÉ
      );
    } catch (_) {
      error = "Erreur lors de la recherche";
    } finally {
      isLoading = false;
    }
  }
}

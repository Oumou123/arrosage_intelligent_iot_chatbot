import '../entities/farming_method.dart';

abstract class FarmingMethodRepository {
  Future<List<FarmingMethod>> getAllMethods();
}



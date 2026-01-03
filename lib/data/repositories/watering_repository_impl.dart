import '../../domain/repositories/watering_repository.dart';

class WateringRepositoryImpl implements WateringRepository {
  bool _isWatering = false;

  @override
  bool get isWatering => _isWatering;

  @override
  Future<void> startWatering() async {
    _isWatering = true;
    print("🌧️ ARROSAGE DÉMARRÉ");
  }

  @override
  Future<void> stopWatering() async {
    _isWatering = false;
    print("☀️ ARROSAGE STOP");
  }
}


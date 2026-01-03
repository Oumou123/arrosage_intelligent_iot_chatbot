abstract class WateringRepository {
  bool get isWatering;
  Future<void> startWatering();
  Future<void> stopWatering();
}

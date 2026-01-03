class SoilHumidity {
  final double soilMoisture;
  final double airHumidity;
  final double temperature;


  SoilHumidity(this.soilMoisture,this.airHumidity, this.temperature) {
    if (soilMoisture < 0 || soilMoisture > 100) {
      throw ArgumentError('L’humidité doit être entre 0 et 100');
    }
  }
  double get percentage => soilMoisture;



  bool needsWatering(double minThreshold) {
    return soilMoisture < minThreshold;
  }

  bool needsStopWatering(double maxThreshold) {
    return soilMoisture >= maxThreshold;
  }
}

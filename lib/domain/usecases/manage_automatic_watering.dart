// domain/usecases/manage_automatic_watering.dart
import 'package:smart_farmings/domain/entities/soil_humidity.dart';

import '../repositories/humidity_repository.dart';
import '../repositories/watering_repository.dart';

class ManageAutomaticWatering {
  final HumidityRepository humidityRepository;
  final WateringRepository wateringRepository;

  ManageAutomaticWatering({
    required this.humidityRepository,
    required this.wateringRepository,
  });

  Future<String> execute() async {
    final soilHumidity = await humidityRepository.getHumidityStream();

    if (soilHumidity.percentage < 40) {
      wateringRepository.startWatering();
      return "🌧️ Arrosage démarré (humidité: ${soilHumidity.percentage.toStringAsFixed(1)}%)";
    } else if (soilHumidity.percentage >= 70) {
      wateringRepository.stopWatering();
      return "☀️ Arrosage arrêté (humidité: ${soilHumidity.percentage.toStringAsFixed(1)}%)";
    } else {
      return "✅ Sol suffisamment humide (${soilHumidity.percentage.toStringAsFixed(1)}%)";
    }
  }


}

extension on Stream<SoilHumidity> {
  get percentage => null;
}
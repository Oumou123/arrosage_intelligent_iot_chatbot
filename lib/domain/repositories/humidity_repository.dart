import '../entities/soil_humidity.dart';

abstract class HumidityRepository {
  Stream<SoilHumidity> getHumidityStream();
}



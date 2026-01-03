import '../../domain/entities/soil_humidity.dart';

class SoilHumidityModel extends SoilHumidity {
  SoilHumidityModel(double percentage) : super(percentage, percentage, percentage);


  factory SoilHumidityModel.fromJson(Map<String, dynamic> json) {
    return SoilHumidityModel(json['percentage']);
  }
}
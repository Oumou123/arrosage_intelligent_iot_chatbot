// lib/data/repositories/humidity_repository_impl.dart

// Supprimez les imports 'dart:math' et 'watering_repository.dart' car plus nécessaires ici

import '../../domain/entities/soil_humidity.dart';
import '../../domain/repositories/humidity_repository.dart';
import '../datasources/remote/sensor_remote_datasource.dart'; // Importez la nouvelle datasource

class HumidityRepositoryImpl implements HumidityRepository {

  // Le repository dépend maintenant de la datasource
  final SensorRemoteDatasource dataSource;

  HumidityRepositoryImpl({required this.dataSource});

  @override
  Stream<SoilHumidity> getHumidityStream() {
    // Le repository écoute le flux de la datasource...
    return dataSource.sensorDataStream.map((sensorData) {
      // ...et transforme le modèle de données (SensorDataModel)
      // en entité du domaine (SoilHumidity).
      return SoilHumidity(
           sensorData.soilMoisture,
            sensorData.airHumidity,
            sensorData.temperature,
            );
    });
  }


}
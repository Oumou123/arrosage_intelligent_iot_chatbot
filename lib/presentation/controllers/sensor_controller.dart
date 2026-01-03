import 'dart:async';

import 'package:equatable/equatable.dart'; // N'oubliez pas d'ajouter la dépendance `equatable` à votre pubspec.yaml
import 'package:smart_farmings/data/models/sensor_data_model.dart'; // Assurez-vous d'importer le bon modèle
import 'package:smart_farmings/domain/entities/soil_humidity.dart';
import 'package:smart_farmings/domain/repositories/humidity_repository.dart';

class SensorController {
  final HumidityRepository repository;

  // StreamController pour diffuser l'état unifié (SensorState) à l'UI.
  final StreamController<SensorState> _stateController = StreamController<SensorState>.broadcast();

  // Stream que l'UI écoutera.
  Stream<SensorState> get stateStream => _stateController.stream;

  // État interne actuel du contrôleur.
  SensorState _currentState = SensorState.initial();

  // Abonnement au flux de données du repository.
  StreamSubscription? _dataSubscription;

  SensorController({required this.repository});

  // Méthode pour démarrer l'écoute des données.
  void initialize() {
    _dataSubscription?.cancel();

    // On s'abonne au flux de données du repository.
    _dataSubscription = repository.getHumidityStream().listen(( SoilHumidity data) {
      // Pour chaque nouvelle donnée reçue, on met à jour l'état.
      _updateState(
        _currentState.copyWith(
          temperature: data.temperature,
          airHumidity: data.airHumidity,
          soilMoisture: data.soilMoisture,
        ),
      );
    } as void Function(SoilHumidity event)?);
  }

  // Met à jour l'état interne et notifie les auditeurs (l'UI).
  void _updateState(SensorState newState) {
    if (newState == _currentState) return; // Évite les reconstructions inutiles grâce à Equatable
    _currentState = newState;
    _stateController.add(_currentState);
  }

  // Méthode pour libérer les ressources.
  void dispose() {
    _dataSubscription?.cancel();
    _stateController.close();
  }
}

// État représentant toutes les données nécessaires à l'écran des capteurs.
// Hérite d'Equatable pour simplifier la comparaison d'objets.
class SensorState extends Equatable {
  final double temperature;
  final double airHumidity;
  final double soilMoisture;

  const SensorState({
    required this.temperature,
    required this.airHumidity,
    required this.soilMoisture,
  });

  // État initial avant de recevoir les premières données.
  factory SensorState.initial() => const SensorState(
    temperature: 0.0,
    airHumidity: 0.0,
    soilMoisture: 0.0,
  );

  // Méthode pour créer une copie de l'état avec des valeurs modifiées.
  // Permet de gérer l'état de manière immuable.
  SensorState copyWith({
    double? temperature,
    double? airHumidity,
    double? soilMoisture,
  }) {
    return SensorState(
      temperature: temperature ?? this.temperature,
      airHumidity: airHumidity ?? this.airHumidity,
      soilMoisture: soilMoisture ?? this.soilMoisture,
    );
  }

  // Les props utilisés par Equatable pour comparer deux instances de SensorState.
  @override
  List<Object?> get props => [temperature, airHumidity, soilMoisture];
}
// lib/sensor_remote_datasource.dart
import 'dart:async';
import 'dart:math';

import '../../models/sensor_data_model.dart';

// Classe pour contenir toutes les données des capteurs


// Le service de simulation, implémenté en Singleton
class SensorRemoteDatasource {
  // --- Singleton Setup ---
  static final SensorRemoteDatasource _instance = SensorRemoteDatasource._internal();
  factory SensorRemoteDatasource() {
    return _instance;
  }
  SensorRemoteDatasource._internal() {
    // Démarrer la simulation dès la création du service
    _startSimulation();
  }

  // --- State Variables ---
  SensorData _currentData = SensorData(
    soilMoisture: 65.0,
    airHumidity: 55.0,
    temperature: 22.0,
  );

  bool _isWatering = false;
  Timer? _simulationTimer;

  // --- Public Stream ---
  // L'UI écoutera ce Stream pour recevoir les nouvelles données
  final _controller = StreamController<SensorData>.broadcast();
  Stream<SensorData> get sensorDataStream => _controller.stream;

  // --- Public Methods ---
  // L'UI utilisera ces méthodes pour interagir avec le "matériel"
  void startWatering() {
    print("💧 [SERVICE] Commande d'arrosage reçue. Démarrage.");
    _isWatering = true;
  }

  void stopWatering() {
    print("🛑 [SERVICE] Commande d'arrêt d'arrosage reçue. Arrêt.");
    _isWatering = false;
  }

  // --- Private Simulation Logic ---
  void _startSimulation() {
    _simulationTimer?.cancel();
    _simulationTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      // Simuler l'humidité du sol
      double newSoilMoisture;
      if (_isWatering) {
        newSoilMoisture = (_currentData.soilMoisture + 4.0).clamp(0.0, 100.0);
      } else {
        newSoilMoisture = (_currentData.soilMoisture - 0.10).clamp(0.0, 100.0);
      }

      // Simuler l'humidité de l'air et la température (variation aléatoire)
      final newAirHumidity = (_currentData.airHumidity + (Random().nextDouble() ) * 2).clamp(30.0, 80.0);
      final newTemperature = (_currentData.temperature + (Random().nextDouble() ) * 0.5).clamp(15.0, 30.0);

      // Mettre à jour l'état interne
      _currentData = SensorData(
        soilMoisture: newSoilMoisture,
        airHumidity: newAirHumidity,
        temperature: newTemperature,
      );

      // Diffuser les nouvelles données à tous les auditeurs
      _controller.add(_currentData);

      print("🌡️ [SERVICE] Nouvelles données -> Sol: ${newSoilMoisture.toStringAsFixed(1)}%, Air: ${newAirHumidity.toStringAsFixed(1)}%, Temp: ${newTemperature.toStringAsFixed(1)}°C");
    });
  }

  void dispose() {
    _simulationTimer?.cancel();
    _controller.close();
  }
}
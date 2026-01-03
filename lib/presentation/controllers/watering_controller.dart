// lib/presentation/controllers/watering_controller.dart

import 'dart:async';
import 'package:smart_farmings/data/repositories/humidity_repository_impl.dart';
import 'package:smart_farmings/domain/usecases/manage_automatic_watering.dart';

import '../../domain/repositories/watering_repository.dart';
import '../widgets/watering_state.dart';

class WateringController {
  final WateringRepository wateringRepository;

  final StreamController<WateringState> _stateController =
  StreamController<WateringState>();

  Stream<WateringState> get stateStream => _stateController.stream;

  Timer? _simulationTimer;
  WateringState _currentState = WateringState.initial();

  WateringController({
    required this.wateringRepository,
    required HumidityRepositoryImpl humidityRepository,
    required ManageAutomaticWatering manageAutomaticWatering,
  });

  void initialize() {
    _updateState(
      _currentState.copyWith(
        isAutoMode: true,
        statusMessage: "Analyse en continu...",
      ),
    );
    _startSimulation();
  }

  void refresh() {
    _updateState(
      WateringState.initial().copyWith(
        statusMessage: "Simulation réinitialisée.",
      ),
    );
  }

  void setMode(bool isAuto) {
    if (_currentState.isAutoMode == isAuto) return;

    var next = _currentState.copyWith(isAutoMode: isAuto);

    if (!isAuto && next.isWatering) {
      wateringRepository.stopWatering();
      next = next.copyWith(isWatering: false);
    }

    next = next.copyWith(
      statusMessage:
      isAuto ? "Analyse en continu..." : "Mode manuel activé.",
    );

    _updateState(next);
  }

  void toggleManualWatering() {
    if (_currentState.isAutoMode) return;

    final shouldWater = !_currentState.isWatering;

    shouldWater
        ? wateringRepository.startWatering()
        : wateringRepository.stopWatering();

    _updateState(
      _currentState.copyWith(
        isWatering: shouldWater,
        statusMessage: shouldWater
            ? "Arrosage manuel démarré."
            : "Arrosage manuel arrêté.",
      ),
    );
  }

  void _startSimulation() {
    _simulationTimer?.cancel();

    _simulationTimer =
        Timer.periodic(const Duration(seconds: 2), (_) {
          final delta = _currentState.isWatering ? 4.0 : -2.0;
          final moisture =
          (_currentState.soilMoisture + delta).clamp(0.0, 100.0);

          var next = _currentState.copyWith(soilMoisture: moisture);

          if (next.isAutoMode) {
            if (!next.isWatering && next.soilMoisture < 40) {
              wateringRepository.startWatering();
              next = next.copyWith(
                isWatering: true,
                statusMessage:
                "Humidité faible. Arrosage automatique démarré.",
              );
            } else if (next.isWatering && next.soilMoisture >= 70) {
              wateringRepository.stopWatering();
              next = next.copyWith(
                isWatering: false,
                statusMessage:
                "Humidité optimale atteinte. Arrosage terminé.",
              );
            }
          }

          _updateState(next);
        });
  }

  void _updateState(WateringState newState) {
    if (newState == _currentState) return;
    _currentState = newState;
    _stateController.add(_currentState);
  }

  void dispose() {
    _simulationTimer?.cancel();
    _stateController.close();
  }
}

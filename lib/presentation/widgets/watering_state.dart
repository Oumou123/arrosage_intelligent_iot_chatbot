// lib/presentation/states/watering_state.dart

// Un simple objet pour contenir toutes les données de l'interface.
class WateringState {
  final bool isWatering;
  final bool isAutoMode;
  final double soilMoisture;
  final double temperature;
  final double airHumidity;
  final String statusMessage;

  WateringState({
    required this.isWatering,
    required this.isAutoMode,
    required this.soilMoisture,
    required this.temperature,
    required this.airHumidity,
    required this.statusMessage,
  });

  // Un constructeur "factory" pour l'état initial, pour éviter les nulls.
  factory WateringState.initial() {
    return WateringState(
      isWatering: false,
      isAutoMode: true,
      soilMoisture: 0.0,
      temperature: 24.0, // Valeur de départ
      airHumidity: 45.0,  // Valeur de départ
      statusMessage: "Initialisation...",
    );
  }

  // Une méthode pratique pour copier l'état en ne changeant que certaines valeurs.
  WateringState copyWith({
    bool? isWatering,
    bool? isAutoMode,
    double? soilMoisture,
    double? temperature,
    double? airHumidity,
    String? statusMessage,
  }) {
    return WateringState(
      isWatering: isWatering ?? this.isWatering,
      isAutoMode: isAutoMode ?? this.isAutoMode,
      soilMoisture: soilMoisture ?? this.soilMoisture,
      temperature: temperature ?? this.temperature,
      airHumidity: airHumidity ?? this.airHumidity,
      statusMessage: statusMessage ?? this.statusMessage,
    );
  }
}
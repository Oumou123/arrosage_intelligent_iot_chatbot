import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../controllers/sensor_controller.dart';

// 1. L'écran attend son contrôleur en paramètre, comme le WateringScreen.
class SensorScreen extends StatefulWidget {
  final SensorController controller;

  const SensorScreen({super.key, required this.controller});

  @override
  State<SensorScreen> createState() => _SensorScreenState();
}

class _SensorScreenState extends State<SensorScreen> {
  // 2. L'état de l'interface est maintenant géré par un seul objet `SensorState`.
  SensorState _currentState = SensorState.initial();
  StreamSubscription<SensorState>? _stateSubscription;

  // Listes pour stocker l'historique des valeurs pour le graphique.
  final List<double> tempHistory = [];
  final List<double> airHumidityHistory = [];
  final List<double> soilHumidityHistory = [];

  @override
  void initState() {
    super.initState();

    // 3. POINT CLÉ : On écoute le Stream du contrôleur.
    _stateSubscription = widget.controller.stateStream.listen((newState) {
      if (!mounted) return;
      setState(() {
        _currentState = newState;
        _updateHistory(newState); // Met à jour l'historique pour le graphique
      });
    });

    // 4. On démarre la logique dans le contrôleur.
    widget.controller.initialize();
  }

  // Met à jour l'historique des données pour le graphique à chaque nouvel état.
  void _updateHistory(SensorState data) {
    tempHistory.add(data.temperature);
    airHumidityHistory.add(data.airHumidity);
    soilHumidityHistory.add(data.soilMoisture);

    // Garde l'historique à une taille maximale de 20 points.
    if (tempHistory.length > 20) {
      tempHistory.removeAt(0);
      airHumidityHistory.removeAt(0);
      soilHumidityHistory.removeAt(0);
    }
  }

  @override
  void dispose() {
    // 5. Nettoyage propre pour éviter les fuites de mémoire.
    _stateSubscription?.cancel();
    widget.controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 6. L'UI utilise les données de `_currentState` pour se construire.
    return Scaffold(
      backgroundColor: const Color(0xFFF5F1EB),
      appBar: AppBar(
        title: const Text("Capteurs en temps réel"),
        backgroundColor: const Color(0xFF3A5A40),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _SensorCard(
              title: "Température",
              value: "${_currentState.temperature.toStringAsFixed(1)} °C",
              icon: Icons.thermostat,
            ),
            _SensorCard(
              title: "Humidité de l'air",
              value: "${_currentState.airHumidity.toStringAsFixed(1)} %",
              icon: Icons.air,
            ),
            _SensorCard(
              title: "Humidité du sol",
              value: "${_currentState.soilMoisture.toStringAsFixed(1)} %",
              icon: Icons.water_drop,
            ),
            const SizedBox(height: 24),
            Expanded(child: _buildChart()),
          ],
        ),
      ),
    );
  }

  Widget _buildChart() {
    // Le graphique est aussi construit à partir de l'historique mis à jour.
    return LineChart(
      LineChartData(
        gridData: FlGridData(show: true),
        titlesData: FlTitlesData(show: false),
        borderData: FlBorderData(show: true),
        lineBarsData: [
          _line(tempHistory, Colors.red),
          _line(airHumidityHistory, Colors.blue),
          _line(soilHumidityHistory, Colors.brown),
        ],
      ),
    );
  }

  LineChartBarData _line(List<double> data, Color color) {
    return LineChartBarData(
      spots: List.generate(
        data.length,
            (i) => FlSpot(i.toDouble(), data.isEmpty ? 0 : data[i]),
      ),
      isCurved: true,
      barWidth: 3,
      dotData: FlDotData(show: false),
      color: color,
    );
  }
}

// Le widget _SensorCard reste inchangé car il est déjà bien conçu.
class _SensorCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _SensorCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF3A5A40), size: 32),
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../controllers/watering_controller.dart';
import 'dart:async';
import 'dart:math' as math;

import '../widgets/watering_state.dart';

class WateringScreen extends StatefulWidget {
  final WateringController controller;

  const WateringScreen({super.key, required this.controller});

  @override
  State<WateringScreen> createState() => _WateringScreenState();
}

class _WateringScreenState extends State<WateringScreen>
    with TickerProviderStateMixin {
  // ----- GESTION D'ÉTAT PROPRE -----
  // L'état de l'interface est maintenant géré par un seul objet `WateringState`.
  // Il est initialisé avec des valeurs par défaut pour éviter les erreurs.
  WateringState _currentState = WateringState.initial();
  StreamSubscription<WateringState>? _stateSubscription;

  // ----- ANIMATIONS (INCHANGÉ) -----
  late AnimationController _waterDropController;
  late AnimationController _waveController;
  late Animation<double> _waterDropAnimation;

  @override
  void initState() {
    super.initState();

    // Initialisation des animations (inchangé)
    _waterDropController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    _waterDropAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _waterDropController, curve: Curves.easeInOut),
    );
    _waveController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();

    // --- POINT CLÉ : ÉCOUTER LE CONTROLLER ---

    _stateSubscription = widget.controller.stateStream.listen((newState) {
      if (!mounted) return;
      setState(() {
        _currentState = newState;
      });
    });


    // On démarre la logique dans le controller.
    // Le controller décidera du mode (auto/manuel) et de la simulation.
    widget.controller.initialize();
  }

  @override
  void dispose() {
    // Nettoyage propre pour éviter les fuites de mémoire
    _stateSubscription?.cancel(); // Très important de se désabonner
    _waterDropController.dispose();
    _waveController.dispose();
    widget.controller.dispose(); // Le controller gère l'arrêt de son propre timer
    super.dispose();
  }

  // --- ACTIONS UTILISATEUR DÉLÉGUÉES AU CONTROLLER ---

  // L'UI ne fait plus de calcul, elle notifie le controller de l'intention de l'utilisateur.
  void _toggleMode(bool isAuto) {
    widget.controller.setMode(isAuto);
  }

  void _toggleManualWatering() {
    widget.controller.toggleManualWatering();
  }

  Future<void> _refreshData() async {
    // L'UI demande simplement au controller de se réinitialiser.
    widget.controller.refresh();
  }

  // --- BUILD METHOD (UTILISE `_currentState`) ---
  // L'interface est reconstruite en utilisant les données de `_currentState`.
  // Elle n'a plus ses propres variables `isWatering`, `soilMoisture`, etc.

  @override
  Widget build(BuildContext context) {
    // On utilise les variables venant de l'état actuel (_currentState)
    final bool isWatering = _currentState.isWatering;
    final bool isAutoMode = _currentState.isAutoMode;
    final double soilMoisture = _currentState.soilMoisture;
    final String decision = _currentState.statusMessage;
    final double temperature = _currentState.temperature;
    final double airHumidity = _currentState.airHumidity;


    return Scaffold(
      backgroundColor: const Color(0xFFE8F4F8),
      appBar: AppBar(
        title: const Text(
          "Arrosage intelligent",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFF2C6E7F),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshData,
            tooltip: "Réinitialiser la simulation",
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              // --- L'INTERFACE VISUELLE (UI) EST EXACTEMENT LA MÊME ---
              // Elle utilise juste les variables du _currentState
              Stack(
                children: [
                  Container(
                    height: 180,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF2C6E7F),
                          Color(0xFF4A9BAD),
                        ],
                      ),
                    ),
                    child: AnimatedBuilder(
                      animation: _waveController,
                      builder: (context, child) {
                        return CustomPaint(
                          painter: WavePainter(
                            animation: _waveController.value,
                            isWatering: isWatering,
                          ),
                          size: Size.infinite,
                        );
                      },
                    ),
                  ),
                  if (isWatering)
                    Positioned.fill(
                      child: AnimatedBuilder(
                        animation: _waterDropAnimation,
                        builder: (context, child) {
                          return CustomPaint(
                            painter: WaterDropsPainter(
                              animation: _waterDropAnimation.value,
                            ),
                          );
                        },
                      ),
                    ),
                  Positioned.fill(
                    child: Center(
                      child: Icon(
                        Icons.water_drop,
                        size: 80,
                        color: isWatering
                            ? Colors.white
                            : Colors.white.withAlpha((250 * 0.5).round()),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Données des capteurs",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2C6E7F),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _SensorCard(
                            icon: Icons.water_drop_outlined,
                            label: "Humidité sol",
                            value: "${soilMoisture.toStringAsFixed(1)}%",
                            color: _getMoistureColor(soilMoisture),
                            percentage: soilMoisture / 100,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _SensorCard(
                            icon: Icons.thermostat,
                            label: "Température",
                            // Utilisation des données de l'état
                            value: "${temperature.toStringAsFixed(1)}°C",
                            color: const Color(0xFFFF6B6B),
                            percentage: temperature / 40,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _SensorCard(
                      icon: Icons.air,
                      label: "Humidité air",
                      value: "${airHumidity.toStringAsFixed(1)}%",
                      color: const Color(0xFF4ECDC4),
                      percentage: airHumidity / 100,
                      isWide: true,
                    ),
                    const SizedBox(height: 24),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: isWatering
                            ? const Color(0xFF4A9BAD).withAlpha((250 * 0.15).round())
                            : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isWatering
                              ? const Color(0xFF4A9BAD)
                              : Colors.grey.shade300,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            isWatering
                                ? Icons.check_circle
                                : Icons.info_outline,
                            color: isWatering
                                ? const Color(0xFF4A9BAD)
                                : const Color(0xFF2C6E7F),
                            size: 40,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            decision,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isWatering
                                  ? const Color(0xFF2C6E7F)
                                  : Colors.grey.shade700,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _ModeButton(
                              label: "Automatique",
                              icon: Icons.auto_awesome,
                              isSelected: isAutoMode,
                              onTap: () => _toggleMode(true),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: _ModeButton(
                              label: "Manuel",
                              icon: Icons.touch_app,
                              isSelected: !isAutoMode,
                              onTap: () => _toggleMode(false),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Le bouton s'active/désactive en fonction du mode
                    if (isAutoMode)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: null, // Désactivé
                          icon: const Icon(Icons.psychology_outlined),
                          label: const Text(
                            "Analyse en continu...",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.shade400,
                            foregroundColor: Colors.white70,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      )
                    else
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _toggleManualWatering,
                          icon: Icon(isWatering ? Icons.stop : Icons.play_arrow),
                          label: Text(
                            isWatering
                                ? "Arrêter l'arrosage"
                                : "Démarrer l'arrosage",
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isWatering
                                ? const Color(0xFFFF6B6B)
                                : const Color(0xFF4A9BAD),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            elevation: 3,
                          ),
                        ),
                      ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getMoistureColor(double moisture) {
    if (moisture < 40) return const Color(0xFFFF6B6B);
    if (moisture < 60) return const Color(0xFFFFD93D);
    return const Color(0xFF6BCF7F);
  }
}


// --- WIDGETS ET PAINTERS PERSONNALISÉS (INCHANGÉS) ---
// Ces widgets n'ont pas besoin d'être modifiés car ils sont déjà "stateless"
// et se reconstruisent avec les données qu'on leur passe.

class _ModeButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ModeButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4A9BAD) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey.shade700,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SensorCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final double percentage;
  final bool isWide;

  const _SensorCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.percentage,
    this.isWide = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isWide ? double.infinity : null,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha((250 * 0.1).round()),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C6E7F),
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: percentage,
              minHeight: 6,
              backgroundColor: color.withAlpha((250 * 0.2).round()),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }
}

class WavePainter extends CustomPainter {
  final double animation;
  final bool isWatering;

  WavePainter({required this.animation, required this.isWatering});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isWatering
          ? const Color(0xFF63C2D7)
          : const Color(0xFF4A9BAD).withAlpha((250 * 0.2).round())
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height * 0.7);

    for (double i = 0; i < size.width; i++) {
      final waveHeight =
          math.sin((i / size.width * 2 * math.pi) + (animation * 2 * math.pi)) *
              10;
      path.lineTo(i, size.height * 0.7 + waveHeight);
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class WaterDropsPainter extends CustomPainter {
  final double animation;
  final int dropCount = 10;
  final math.Random random = math.Random();

  WaterDropsPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withAlpha((250 * 0.7).round())
      ..style = PaintingStyle.fill;

    for (int i = 0; i < dropCount; i++) {
      final randomX = random.nextDouble() * size.width;
      final startY = -50.0;
      final endY = size.height;
      final dropProgress = (animation + (i.toDouble() / dropCount)) % 1.0;

      final currentY = startY + (endY - startY) * dropProgress;

      canvas.drawCircle(Offset(randomX, currentY), 3.0, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}


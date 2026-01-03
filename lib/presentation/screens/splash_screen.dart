import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<double> _logoAnimation;
  late Animation<double> _logoRotation;

  bool _showText = false;
  final String _text = "Smart Farming";
  List<AnimationController> _letterControllers = [];
  List<Animation<double>> _letterAnimations = [];

  @override
  void initState() {
    super.initState();

    // Animation du logo (roulement et position)
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _logoAnimation = Tween<double>(begin: -200, end: 0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOutBack),
    );

    _logoRotation = Tween<double>(begin: 0, end: 8).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOut),
    );

    // Démarrer l'animation du logo
    _logoController.forward().then((_) {
      setState(() => _showText = true);
      _startTextAnimation();
    });

    // Navigation après toutes les animations
    Future.delayed(const Duration(milliseconds: 4000), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => DashboardScreen()),
      );
    });
  }

  void _startTextAnimation() {
    // Créer une animation pour chaque lettre
    for (int i = 0; i < _text.length; i++) {
      final controller = AnimationController(
        duration: const Duration(milliseconds: 300),
        vsync: this,
      );

      final animation = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: controller, curve: Curves.elasticOut),
      );

      _letterControllers.add(controller);
      _letterAnimations.add(animation);

      // Délai progressif pour chaque lettre
      Future.delayed(Duration(milliseconds: i * 80), () {
        if (mounted) controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    for (var controller in _letterControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo animé
            AnimatedBuilder(
              animation: _logoController,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _logoAnimation.value),
                  child: Transform.rotate(
                    angle: _logoRotation.value * 3.14159,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black,
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

            // Texte animé lettre par lettre
            if (_showText)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(_text.length, (index) {
                  if (index >= _letterAnimations.length) {
                    return const SizedBox.shrink();
                  }

                  return AnimatedBuilder(
                    animation: _letterAnimations[index],
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _letterAnimations[index].value,
                        child: Opacity(
                          opacity: _letterAnimations[index].value,
                          child: Text(
                            _text[index],
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  color: Colors.black,
                                  offset: const Offset(2, 2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),

            // Emoji qui apparaît à la fin
            if (_showText && _letterControllers.isNotEmpty)
              AnimatedBuilder(
                animation: _letterControllers.last,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _letterControllers.last.value,
                    child: const Text(
                      " 🌱",
                      style: TextStyle(fontSize: 28),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
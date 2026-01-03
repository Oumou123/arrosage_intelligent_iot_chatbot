import 'package:flutter/material.dart';
// Importez les nouvelles implémentations de repository
import 'package:smart_farmings/data/repositories/humidity_repository_impl.dart';
import 'package:smart_farmings/data/repositories/watering_repository_impl.dart';
import 'package:smart_farmings/domain/usecases/manage_automatic_watering.dart';
import '../../data/datasources/remote/sensor_remote_datasource.dart';
import '../../data/repositories/farming_repository_impl.dart';
import '../../data/services/flutter_speech_service.dart';
import '../../domain/usecases/ask_chatbot.dart';
import '../../domain/usecases/get_agricultural_advice.dart';
import '../../domain/usecases/search_farming_by_climate.dart';
import '../controllers/farming_search_controller.dart';
import '../controllers/chatbot_controller.dart';

import '../controllers/sensor_controller.dart';
import '../controllers/watering_controller.dart';
import 'sensor_screen.dart';
import 'search_screen.dart';
import 'chatbot_screen.dart';
import 'watering_screen.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  // 🔌 Injection manuelle (simple, claire, propre)
  final farmingRepository = FarmingMethodRepositoryImpl();
  // ✨ Instanciez les repositories pour l'arrosage
  final humidityRepository = HumidityRepositoryImpl(dataSource: SensorRemoteDatasource());
  final wateringRepository = WateringRepositoryImpl();


  // 🎨 Palette de couleurs agriculture naturelle
  static const Color primaryGreen = Color(0xFF2D5F3F); // Vert forêt profond
  static const Color accentGreen = Color(0xFF4A7C59); // Vert sauge
  static const Color lightGreen = Color(0xFF6B9B7C); // Vert menthe doux
  static const Color earthBrown = Color(0xFF8B6F47); // Brun terre
  static const Color skyBlue = Color(0xFF5B8BA0); // Bleu ciel doux
  static const Color sunYellow = Color(0xFFD4A574); // Jaune paille
  static const Color warmBeige = Color(0xFFF5F0E8); // Beige chaud
  static const Color softCream = Color(0xFFFAF7F2);



  @override
  Widget build(BuildContext context) {
    final searchController = FarmingSearchController(
      SearchFarmingByClimate(farmingRepository),
    );

    final chatbotController = ChatbotController(
      askChatbot: AskChatbot(
          getAdvice: GetAgriculturalAdvice(farmingRepository),
          manageWatering: ManageAutomaticWatering(
              humidityRepository: humidityRepository,
              wateringRepository: wateringRepository)),
      // CORRECTION : Fournissez une instance du service vocal
      speechService: FlutterSpeechService(), // Ou une autre implémentation concrète
    );



    // ✅ CORRECTION : Initialisation du contrôleur avec les vraies dépendances
    final wateringController = WateringController(
      manageAutomaticWatering: ManageAutomaticWatering(
        humidityRepository: humidityRepository,
        wateringRepository: wateringRepository,
      ),
      humidityRepository: humidityRepository, wateringRepository: wateringRepository,
    );

    return Scaffold(
      backgroundColor: softCream,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 80,
        title: Row(
          children: [
            // Logo
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: primaryGreen.withAlpha((255 * 0.1).round()),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: Image.asset(
                'assets/images/logo.png',
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 12),
            // Titre
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Smart Farming 🌱",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: primaryGreen,
                  ),
                ),
                Text(
                  "Gérez vos cultures intelligemment",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF7A7A7A),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Message de bienvenue
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    primaryGreen,
                    accentGreen,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: primaryGreen.withAlpha((255 * 0.2).round()),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Bienvenue ! 👋",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Gérez vos cultures avec précision et optimisez vos récoltes grâce à l'agriculture intelligente",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Grille des cartes
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.95,
                children: [
                  _DashboardCard(
                    title: "Capteurs",
                    subtitle: "Surveillez vos données",
                    icon: Icons.sensors,
                    backgroundColor: const Color(0xFFE8F3ED), // Vert très pâle
                    iconColor: accentGreen,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) =>  SensorScreen(
                          controller: SensorController(repository: humidityRepository)
                        ),
                        ),
                      );
                    },
                  ),
                  _DashboardCard(
                    title: "Arrosage",
                    subtitle: "Contrôlez l'irrigation",
                    icon: Icons.water_drop,
                    backgroundColor: const Color(0xFFE3EEF3), // Bleu très pâle
                    iconColor: skyBlue,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => WateringScreen(
                            controller: wateringController,
                          ),
                        ),
                      );
                    },
                  ),
                  _DashboardCard(
                    title: "Recherche",
                    subtitle: "Explorez les méthodes",
                    icon: Icons.search,
                    backgroundColor: const Color(0xFFF5EEE3), // Beige pâle
                    iconColor: earthBrown,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SearchScreen(
                            controller: searchController,
                          ),
                        ),
                      );
                    },
                  ),
                  _DashboardCard(
                    title: "Assistant IA",
                    subtitle: "Obtenez des conseils",
                    icon: Icons.chat_bubble_outline,
                    backgroundColor: const Color(0xFFFFF8EE), // Jaune très pâle
                    iconColor: sunYellow,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChatbotScreen(
                            controller: chatbotController,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final VoidCallback onTap;

  const _DashboardCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        splashColor: iconColor.withAlpha((255 * 0.1).round()),
        highlightColor: iconColor.withAlpha((255 * 0.05).round()),
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: iconColor.withAlpha((255 * 0.15).round()),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: iconColor.withAlpha((255 * 0.08).round()),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icône
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: iconColor.withAlpha((255 * 0.15).round()),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    icon,
                    size: 28,
                    color: iconColor,
                  ),
                ),
                const Spacer(),

                // Titre
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: iconColor.withAlpha((255 * 0.9).round()),
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 4),

                // Sous-titre
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: iconColor.withAlpha((255 * 0.6).round()),
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
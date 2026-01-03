import 'package:flutter/material.dart';
import '../../domain/entities/farming_method.dart';
import '../../domain/entities/getting_started_step.dart';

class FarmingMethodDetailScreen extends StatefulWidget {
  final FarmingMethod method;
  final List<GettingStartedStep> steps;

  const FarmingMethodDetailScreen({
    super.key,
    required this.method,
    required this.steps,
  });

  @override
  State<FarmingMethodDetailScreen> createState() =>
      _FarmingMethodDetailScreenState();
}

class _FarmingMethodDetailScreenState extends State<FarmingMethodDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Color _getMethodColor() {
    switch (widget.method.name) {
      case "Culture bio-intensive":
        return Colors.green.shade600;
      case "Permaculture":
        return Colors.teal.shade600;
      case "Hydroponie":
        return Colors.blue.shade600;
      case "Agriculture régénérative":
        return Colors.brown.shade600;
      default:
        return Colors.green.shade600;
    }
  }

  @override
  Widget build(BuildContext context) {
    final methodColor = _getMethodColor();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 🎨 AppBar avec image header
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: methodColor,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                widget.method.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: Colors.black45,
                      offset: Offset(0, 1),
                      blurRadius: 3,
                    ),
                  ],
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      methodColor,
                      methodColor.withAlpha((255 * 0.8).round()),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    // Pattern décoratif
                    Positioned.fill(
                      child: Opacity(
                        opacity: 0.1,
                        child: Image.asset(
                          'assets/images/logo.png',
                          repeat: ImageRepeat.repeat,
                        ),
                      ),
                    ),
                    // Icône centrale
                    Center(
                      child: Icon(
                        _getMethodIcon(),
                        size: 80,
                        color: Colors.white.withAlpha((255 * 0.3).round()),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 📝 Contenu principal
          SliverToBoxAdapter(
            child: Column(
              children: [
                // Carte d'infos rapides
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha((255 * 0.05).round()),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Description
                      Text(
                        widget.method.description,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: Color(0xFF424242),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Infos clés en badges
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _InfoChip(
                            icon: Icons.thermostat,
                            label: widget.method.climate.name,
                            color: Colors.orange,
                          ),
                          _InfoChip(
                            icon: Icons.bar_chart,
                            label: widget.method.level.name,
                            color: Colors.purple,
                          ),
                          _InfoChip(
                            icon: Icons.location_city,
                            label: widget.method.environment.name,
                            color: Colors.blue,
                          ),
                          _InfoChip(
                            icon: Icons.crop_square,
                            label: "${widget.method.minSurface}m² min",
                            color: Colors.green,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Rendement estimé
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.green.shade200,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.trending_up,
                              color: Colors.green.shade700,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Rendement estimé",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.green.shade700,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    widget.method.estimatedYield,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green.shade900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Tabs pour organiser le contenu
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(
                      color: methodColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.grey.shade600,
                    labelStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                    tabs: const [
                      Tab(text: "Démarrage"),
                      Tab(text: "Avantages"),
                      Tab(text: "Contraintes"),
                      Tab(text: "Exemples"),
                    ],
                  ),
                ),

                // Contenu des tabs
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.6,
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      // Onglet 1 : Étapes de démarrage
                      _buildStepsTab(),

                      // Onglet 2 : Avantages
                      _buildAdvantagesTab(),

                      // Onglet 3 : Contraintes
                      _buildConstraintsTab(),

                      // Onglet 4 : Exemples
                      _buildExamplesTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getMethodIcon() {
    switch (widget.method.name) {
      case "Culture bio-intensive":
        return Icons.grass;
      case "Permaculture":
        return Icons.nature;
      case "Hydroponie":
        return Icons.water_drop;
      case "Agriculture régénérative":
        return Icons.eco;
      default:
        return Icons.agriculture;
    }
  }

  Widget _buildStepsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: widget.steps.length,
      itemBuilder: (context, index) {
        final step = widget.steps[index];
        return _StepCard(
          step: step,
          color: _getMethodColor(),
        );
      },
    );
  }

  Widget _buildAdvantagesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: widget.method.advantages.length,
      itemBuilder: (context, index) {
        return _BulletPoint(
          text: widget.method.advantages[index],
          icon: Icons.check_circle,
          color: Colors.green,
        );
      },
    );
  }

  Widget _buildConstraintsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: widget.method.constraints.length,
      itemBuilder: (context, index) {
        return _BulletPoint(
          text: widget.method.constraints[index],
          icon: Icons.warning_amber_rounded,
          color: Colors.orange,
        );
      },
    );
  }

  Widget _buildExamplesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: widget.method.examples.length,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha((255 * 0.03).round()),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _getMethodColor().withAlpha((255 * 0.1).round()),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.business,
                  color: _getMethodColor(),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  widget.method.examples[index],
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Widget pour les chips d'information
class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _InfoChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withAlpha((255 * 0.1).round()),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withAlpha((255 * 0.03).round())),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// Widget pour les cartes d'étapes
class _StepCard extends StatelessWidget {
  final GettingStartedStep step;
  final Color color;

  const _StepCard({
    required this.step,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((255 * 0.05).round()),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header de l'étape
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withAlpha((255 * 0.1).round()),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      "${step.order}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    step.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Description de l'étape
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              step.description,
              style: const TextStyle(
                fontSize: 14,
                height: 1.6,
                color: Color(0xFF424242),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Widget pour les points de liste
class _BulletPoint extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;

  const _BulletPoint({
    required this.text,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Color(0xFF424242),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
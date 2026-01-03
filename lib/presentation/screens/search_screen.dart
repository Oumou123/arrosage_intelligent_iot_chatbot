import 'package:flutter/material.dart';
import '../../domain/entities/climate.dart';
import '../../domain/entities/farming_method.dart';
import '../controllers/farming_search_controller.dart';
import 'farming_method_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final FarmingSearchController controller;

  const SearchScreen({
    super.key,
    required this.controller,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  ClimateType? selectedClimate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F1EB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          "Recherche Agricole",
          style: TextStyle(
            color: Color(0xFF3A5A40),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFF3A5A40),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Choisis ton climat",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3A5A40),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Les méthodes proposées sont adaptées à ton environnement.",
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 20),

            _ClimateSelector(
              selected: selectedClimate,
              onSelected: (climate) async {
                setState(() {
                  selectedClimate = climate;
                });
                await widget.controller.searchByClimate(climate);
                setState(() {});
              },
            ),

            const SizedBox(height: 24),

            Expanded(
              child: _buildResults(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResults() {
    if (widget.controller.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (widget.controller.error != null) {
      return Center(child: Text(widget.controller.error!));
    }

    if (widget.controller.results.isEmpty) {
      return const Center(
        child: Text(
          "Aucune méthode trouvée pour ce climat.",
          style: TextStyle(color: Colors.black54),
        ),
      );
    }

    return ListView.builder(
      itemCount: widget.controller.results.length,
      itemBuilder: (_, index) {
        final method = widget.controller.results[index];
        return _FarmingMethodCard(method: method);
      },
    );
  }
}

class _ClimateSelector extends StatelessWidget {
  final ClimateType? selected;
  final ValueChanged<ClimateType> onSelected;

  const _ClimateSelector({
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      children: ClimateType.values.map((climate) {
        final isSelected = climate == selected;

        return ChoiceChip(
          label: Text(climate.name),
          selected: isSelected,
          selectedColor: const Color(0xFF3A5A40),
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
          onSelected: (_) => onSelected(climate),
        );
      }).toList(),
    );
  }
}
class _FarmingMethodCard extends StatelessWidget {
  final FarmingMethod method;

  const _FarmingMethodCard({required this.method});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFDAD7CD),
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        title: Text(
          method.name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF3A5A40),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            method.description,
            style: const TextStyle(fontSize: 14),
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Color(0xFF3A5A40),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => FarmingMethodDetailScreen(method: method, steps: method.steps),
            ),
          );
        },
      ),
    );
  }
}


import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/restaurant.dart';

/// Список ресторанів із сортуванням (параметр запиту `sort=rating|distance`).
class RestaurantsScreen extends StatelessWidget {
  const RestaurantsScreen({super.key, this.sort});

  final String? sort;

  @override
  Widget build(BuildContext context) {
    final byDistance = sort == 'distance';
    final list = [...restaurants]..sort((a, b) => byDistance
        ? a.distanceKm.compareTo(b.distanceKm)
        : b.rating.compareTo(a.rating));
    return Scaffold(
      appBar: AppBar(title: const Text('Ресторани')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('За рейтингом'),
                  selected: !byDistance,
                  onSelected: (_) => context.go('/restaurants?sort=rating'),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('За відстанню'),
                  selected: byDistance,
                  onSelected: (_) => context.go('/restaurants?sort=distance'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, i) {
                final r = list[i];
                return ListTile(
                  title: Text(r.name),
                  subtitle: Text(
                      '${r.cuisine} · ★ ${r.rating} · ${r.distanceKm} км'),
                  onTap: () => context.go('/restaurants/${r.id}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

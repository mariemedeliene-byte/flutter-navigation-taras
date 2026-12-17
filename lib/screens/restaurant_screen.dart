import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/restaurant.dart';

/// Меню ресторану. Працює без `extra`: дані шукаються за restaurantId.
class RestaurantScreen extends StatelessWidget {
  const RestaurantScreen({super.key, required this.restaurantId});

  final String restaurantId;

  @override
  Widget build(BuildContext context) {
    final r = findRestaurant(restaurantId);
    if (r == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Ресторан не знайдено')),
        body: Center(child: Text('Немає ресторану з id=$restaurantId')),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(r.name)),
      body: ListView(
        children: [
          ListTile(
            title: Text(r.cuisine),
            subtitle: Text('★ ${r.rating} · ${r.distanceKm} км'),
          ),
          const Divider(),
          for (final d in r.dishes)
            ListTile(
              title: Text(d.name),
              subtitle: Text('${d.price} грн'),
              onTap: () => context.go('/restaurants/${r.id}/dish/${d.id}'),
            ),
        ],
      ),
    );
  }
}

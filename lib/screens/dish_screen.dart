import 'package:material_ui/material_ui.dart';

import '../models/restaurant.dart';
import '../state/app_state.dart';

/// Картка страви з кнопкою «У кошик». Працює без `extra`.
class DishScreen extends StatelessWidget {
  const DishScreen({
    super.key,
    required this.restaurantId,
    required this.dishId,
  });

  final String restaurantId;
  final String dishId;

  @override
  Widget build(BuildContext context) {
    final dish = findDish(restaurantId, dishId);
    if (dish == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Страву не знайдено')),
        body: Center(child: Text('Немає страви $restaurantId/$dishId')),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(dish.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${dish.price} грн',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Text(dish.description),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  appState.addToCart(restaurantId, dishId);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('«${dish.name}» додано в кошик')),
                  );
                },
                child: const Text('У кошик'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

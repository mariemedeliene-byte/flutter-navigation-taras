import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/restaurant.dart';
import '../state/app_state.dart';

/// Кошик. Адресу доставки повертає екран `/address` через context.pop.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  Future<void> _pickAddress(BuildContext context) async {
    final picked = await context.push<String>('/address');
    if (picked != null) appState.setAddress(picked);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final entries = appState.cart.entries.toList();
        return Scaffold(
          appBar: AppBar(title: const Text('Кошик')),
          body: Column(
            children: [
              Expanded(
                child: entries.isEmpty
                    ? const Center(child: Text('Кошик порожній'))
                    : ListView(
                        children: [
                          for (final e in entries) _line(e.key, e.value),
                        ],
                      ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.place),
                title: Text(appState.address ?? 'Адресу не обрано'),
                trailing: TextButton(
                  onPressed: () => _pickAddress(context),
                  child: const Text('Обрати адресу'),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => context.push('/checkout'),
                    child: Text('Оформити замовлення · ${appState.cartTotal} грн'),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _line(String key, int qty) {
    final parts = key.split(':');
    final dish = findDish(parts[0], parts[1]);
    return ListTile(
      title: Text(dish?.name ?? key),
      subtitle: Text('${dish?.price ?? 0} грн x $qty'),
      trailing: IconButton(
        icon: const Icon(Icons.remove_circle_outline),
        tooltip: 'Прибрати одну',
        onPressed: () => appState.removeOne(key),
      ),
    );
  }
}

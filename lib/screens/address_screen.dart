import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/restaurant.dart';

/// Вибір адреси доставки. Результат повертається через context.pop(address).
class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Адреса доставки')),
      body: ListView(
        children: [
          for (final a in deliveryAddresses)
            ListTile(
              leading: const Icon(Icons.place_outlined),
              title: Text(a),
              onTap: () => context.pop(a),
            ),
        ],
      ),
    );
  }
}

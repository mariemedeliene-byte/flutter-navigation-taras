import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key, required this.location});

  final String location;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Сторінку не знайдено')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Невідома адреса: $location'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.go('/restaurants'),
              child: const Text('До ресторанів'),
            ),
          ],
        ),
      ),
    );
  }
}

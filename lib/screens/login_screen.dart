import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';

/// Умовний вхід. Після входу redirect сам повертає на адресу `from`.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key, this.from});

  final String? from;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Вхід')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(from == null
                ? 'Увійдіть, щоб продовжити'
                : 'Для переходу на $from потрібен вхід'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: appState.logIn,
              child: const Text('Увійти'),
            ),
          ],
        ),
      ),
    );
  }
}

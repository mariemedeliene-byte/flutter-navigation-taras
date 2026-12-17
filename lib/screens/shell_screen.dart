import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';

/// Нижня навігація; стан кожної вкладки зберігається (indexedStack).
class ShellScreen extends StatelessWidget {
  const ShellScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: ListenableBuilder(
        listenable: appState,
        builder: (context, _) => NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (i) => navigationShell.goBranch(
            i,
            initialLocation: i == navigationShell.currentIndex,
          ),
          destinations: [
            const NavigationDestination(
                icon: Icon(Icons.restaurant), label: 'Ресторани'),
            NavigationDestination(
              icon: Icon(Icons.shopping_cart),
              label: appState.cartCount == 0
                  ? 'Кошик'
                  : 'Кошик (${appState.cartCount})',
            ),
            const NavigationDestination(
                icon: Icon(Icons.receipt_long), label: 'Замовлення'),
          ],
        ),
      ),
    );
  }
}

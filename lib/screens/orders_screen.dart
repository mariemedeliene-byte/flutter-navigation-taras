import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';

/// Замовлення з TabBar «Активні / Виконані».
class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Замовлення'),
          bottom: const TabBar(
            tabs: [Tab(text: 'Активні'), Tab(text: 'Виконані')],
          ),
        ),
        body: ListenableBuilder(
          listenable: appState,
          builder: (context, _) => TabBarView(
            children: [
              _list(appState.orders.where((o) => o.active).toList(), true),
              _list(appState.orders.where((o) => !o.active).toList(), false),
            ],
          ),
        ),
      ),
    );
  }

  Widget _list(List<Order> orders, bool active) {
    if (orders.isEmpty) {
      return Center(
        child: Text(active ? 'Активних замовлень немає' : 'Виконаних немає'),
      );
    }
    return ListView(
      children: [
        for (final o in orders)
          ListTile(
            title: Text('Замовлення №${o.id} · ${o.total} грн'),
            subtitle: Text(
              '${o.summary}\n${o.address}'
              '${o.comment.isEmpty ? '' : '\nКоментар: ${o.comment}'}',
            ),
            isThreeLine: true,
            trailing: active
                ? TextButton(
                    onPressed: () => appState.completeOrder(o.id),
                    child: const Text('Доставлено'),
                  )
                : null,
          ),
      ],
    );
  }
}

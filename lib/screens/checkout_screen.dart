import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';

/// Оформлення замовлення (захищений маршрут). Форма коментаря під PopScope:
/// вихід з незбереженим коментарем - лише після підтвердження.
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _comment = TextEditingController();
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    _comment.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<bool> _confirmLeave() async {
    final leave = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Вийти без оформлення?'),
        content: const Text('Коментар до замовлення буде втрачено.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Лишитися'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Вийти'),
          ),
        ],
      ),
    );
    return leave ?? false;
  }

  void _submit() {
    final comment = _comment.text.trim();
    setState(() => _submitted = true);
    context.go('/orders');
    // Кошик очищаємо після переходу, щоб redirect не перехопив /checkout.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => appState.placeOrder(comment: comment),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dirty = _comment.text.trim().isNotEmpty && !_submitted;
    final address = appState.address;
    return PopScope(
      canPop: !dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final leave = await _confirmLeave();
        if (!context.mounted || !leave) return;
        _comment.clear();
        context.pop();
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Оформлення замовлення')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Сума: ${appState.cartTotal} грн',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(address == null
                  ? 'Адресу не обрано - оберіть її в кошику'
                  : 'Доставка: $address'),
              const SizedBox(height: 16),
              TextField(
                controller: _comment,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Коментар до замовлення',
                  border: OutlineInputBorder(),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: address == null ? null : _submit,
                  child: const Text('Підтвердити замовлення'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

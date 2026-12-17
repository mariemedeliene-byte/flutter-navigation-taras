import 'package:material_ui/material_ui.dart';

import 'router.dart';

void main() => runApp(const FoodApp());

class FoodApp extends StatelessWidget {
  const FoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Доставка їжі',
      theme: ThemeData(colorSchemeSeed: Colors.deepOrange),
      routerConfig: router,
    );
  }
}

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'screens/address_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/dish_screen.dart';
import 'screens/error_screen.dart';
import 'screens/login_screen.dart';
import 'screens/orders_screen.dart';
import 'screens/restaurant_screen.dart';
import 'screens/restaurants_screen.dart';
import 'screens/shell_screen.dart';
import 'state/app_state.dart';

final GlobalKey<NavigatorState> rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');

final GoRouter router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/restaurants',
  refreshListenable: appState,
  errorBuilder: (context, state) => ErrorScreen(location: state.uri.toString()),
  redirect: (context, state) {
    final path = state.uri.path;
    if (path == '/checkout') {
      // Умова 1: немає входу -> /login (з адресою, куди йшов користувач).
      if (!appState.loggedIn) {
        return Uri(
          path: '/login',
          queryParameters: {'from': state.uri.toString()},
        ).toString();
      }
      // Умова 2: порожній кошик -> /restaurants.
      if (appState.cartIsEmpty) return '/restaurants';
    }
    if (path == '/login' && appState.loggedIn) {
      return state.uri.queryParameters['from'] ?? '/restaurants';
    }
    return null;
  },
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) =>
          LoginScreen(from: state.uri.queryParameters['from']),
    ),
    // Вибір адреси повертає результат через context.pop(address).
    GoRoute(
      path: '/address',
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state) => const AddressScreen(),
    ),
    // Захищений маршрут, відкривається поверх нижньої панелі.
    GoRoute(
      path: '/checkout',
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state) => const CheckoutScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          ShellScreen(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/restaurants', // ?sort=rating|distance
              builder: (context, state) => RestaurantsScreen(
                sort: state.uri.queryParameters['sort'],
              ),
              routes: [
                GoRoute(
                  path: ':restaurantId',
                  builder: (context, state) => RestaurantScreen(
                    restaurantId: state.pathParameters['restaurantId']!,
                  ),
                  routes: [
                    GoRoute(
                      path: 'dish/:dishId',
                      builder: (context, state) => DishScreen(
                        restaurantId: state.pathParameters['restaurantId']!,
                        dishId: state.pathParameters['dishId']!,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/cart',
              builder: (context, state) => const CartScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/orders',
              builder: (context, state) => const OrdersScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);

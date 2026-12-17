import 'package:flutter/foundation.dart';

import '../models/restaurant.dart';

/// Замовлення (активне або виконане).
class Order {
  Order({
    required this.id,
    required this.summary,
    required this.total,
    required this.address,
    this.comment = '',
    this.active = true,
  });

  final int id;
  final String summary;
  final int total;
  final String address;
  final String comment;
  bool active;
}

/// Стан застосунку: вхід, кошик, адреса й замовлення (у пам'яті).
class AppState extends ChangeNotifier {
  bool _loggedIn = false;
  String? _address;
  int _nextOrderId = 2;

  /// Кошик: ключ `restaurantId:dishId` -> кількість.
  final Map<String, int> _cart = {};
  final List<Order> _orders = [
    Order(
      id: 1,
      summary: 'Піца Маргарита x1',
      total: 180,
      address: 'вул. Шевченка, 12, кв. 5',
      active: false,
    ),
  ];

  bool get loggedIn => _loggedIn;
  String? get address => _address;
  Map<String, int> get cart => Map.unmodifiable(_cart);
  bool get cartIsEmpty => _cart.isEmpty;
  List<Order> get orders => List.unmodifiable(_orders);

  int get cartCount => _cart.values.fold(0, (a, b) => a + b);

  int get cartTotal {
    var sum = 0;
    _cart.forEach((key, qty) {
      final parts = key.split(':');
      final dish = findDish(parts[0], parts[1]);
      if (dish != null) sum += dish.price * qty;
    });
    return sum;
  }

  void logIn() {
    _loggedIn = true;
    notifyListeners();
  }

  void logOut() {
    _loggedIn = false;
    notifyListeners();
  }

  void addToCart(String restaurantId, String dishId) {
    final key = '$restaurantId:$dishId';
    _cart[key] = (_cart[key] ?? 0) + 1;
    notifyListeners();
  }

  void removeOne(String key) {
    final qty = _cart[key];
    if (qty == null) return;
    if (qty <= 1) {
      _cart.remove(key);
    } else {
      _cart[key] = qty - 1;
    }
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  void setAddress(String address) {
    _address = address;
    notifyListeners();
  }

  /// Створює активне замовлення з вмісту кошика й очищає кошик.
  void placeOrder({String comment = ''}) {
    final lines = <String>[];
    _cart.forEach((key, qty) {
      final parts = key.split(':');
      final dish = findDish(parts[0], parts[1]);
      if (dish != null) lines.add('${dish.name} x$qty');
    });
    _orders.insert(
      0,
      Order(
        id: _nextOrderId++,
        summary: lines.join(', '),
        total: cartTotal,
        address: _address ?? '',
        comment: comment,
      ),
    );
    _cart.clear();
    notifyListeners();
  }

  void completeOrder(int id) {
    for (final o in _orders) {
      if (o.id == id) o.active = false;
    }
    notifyListeners();
  }
}

/// Єдиний екземпляр стану (використовується також як refreshListenable роутера).
final AppState appState = AppState();

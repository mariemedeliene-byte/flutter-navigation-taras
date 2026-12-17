/// Ресторан (тестові дані, у пам'яті).
class Restaurant {
  const Restaurant({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.distanceKm,
    required this.dishes,
  });

  final String id;
  final String name;
  final String cuisine;
  final double rating;
  final double distanceKm;
  final List<Dish> dishes;
}

/// Страва з меню ресторану.
class Dish {
  const Dish({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
  });

  final String id;
  final String name;
  final String description;

  /// Ціна в гривнях.
  final int price;
}

const List<Restaurant> restaurants = [
  Restaurant(
    id: '1',
    name: 'Пузата хата',
    cuisine: 'Українська',
    rating: 4.7,
    distanceKm: 2.4,
    dishes: [
      Dish(id: '1', name: 'Борщ з пампушками', description: 'Класичний борщ зі сметаною і часниковими пампушками.', price: 130),
      Dish(id: '2', name: 'Вареники з картоплею', description: 'Домашні вареники зі шкварками та цибулею.', price: 110),
      Dish(id: '3', name: 'Деруни', description: 'Картопляні деруни зі сметаною.', price: 95),
      Dish(id: '4', name: 'Узвар', description: 'Компот із сушених фруктів.', price: 40),
    ],
  ),
  Restaurant(
    id: '2',
    name: 'Napoli',
    cuisine: 'Італійська',
    rating: 4.5,
    distanceKm: 0.9,
    dishes: [
      Dish(id: '1', name: 'Піца Маргарита', description: 'Томати, моцарела, базилік.', price: 180),
      Dish(id: '2', name: 'Паста карбонара', description: 'Спагеті, бекон, пармезан, жовток.', price: 210),
      Dish(id: '3', name: 'Різото з грибами', description: 'Кремове різото з білими грибами.', price: 230),
      Dish(id: '4', name: 'Тірамісу', description: 'Десерт з маскарпоне та кавою.', price: 120),
    ],
  ),
  Restaurant(
    id: '3',
    name: 'Токіо Рол',
    cuisine: 'Японська',
    rating: 4.2,
    distanceKm: 3.8,
    dishes: [
      Dish(id: '1', name: 'Рол Філадельфія', description: 'Лосось, вершковий сир, огірок.', price: 260),
      Dish(id: '2', name: 'Рол Каліфорнія', description: 'Краб, авокадо, ікра тобіко.', price: 240),
      Dish(id: '3', name: 'Місо-суп', description: 'Бульйон з тофу і водоростями.', price: 90),
      Dish(id: '4', name: 'Гюдза', description: 'Смажені пельмені зі свининою.', price: 150),
    ],
  ),
  Restaurant(
    id: '4',
    name: 'Burger Lab',
    cuisine: 'Бургери',
    rating: 4.0,
    distanceKm: 1.5,
    dishes: [
      Dish(id: '1', name: 'Чізбургер', description: 'Яловичина, чедар, соус, маринований огірок.', price: 160),
      Dish(id: '2', name: 'Курячий бургер', description: 'Хрусткий курячий філе з коулсло.', price: 150),
      Dish(id: '3', name: 'Картопля фрі', description: 'Велика порція з соусом.', price: 70),
      Dish(id: '4', name: 'Мілкшейк', description: 'Ванільний мілкшейк.', price: 85),
    ],
  ),
  Restaurant(
    id: '5',
    name: 'Шаурма Хаус',
    cuisine: 'Східна',
    rating: 3.8,
    distanceKm: 0.5,
    dishes: [
      Dish(id: '1', name: 'Шаурма куряча', description: 'Курка, овочі, часниковий соус у лаваші.', price: 120),
      Dish(id: '2', name: 'Фалафель', description: 'Нутові кульки з хумусом.', price: 100),
      Dish(id: '3', name: 'Хумус', description: 'Хумус з оливковою олією та пітою.', price: 85),
      Dish(id: '4', name: 'Лимонад', description: 'Домашній лимонад з м\'ятою.', price: 55),
    ],
  ),
];

/// Список адрес доставки для екрана вибору.
const List<String> deliveryAddresses = [
  'вул. Шевченка, 12, кв. 5',
  'просп. Свободи, 40, офіс 3',
  'вул. Лесі Українки, 7',
  'пров. Садовий, 2, кв. 18',
];

Restaurant? findRestaurant(String id) {
  for (final r in restaurants) {
    if (r.id == id) return r;
  }
  return null;
}

Dish? findDish(String restaurantId, String dishId) {
  final r = findRestaurant(restaurantId);
  if (r == null) return null;
  for (final d in r.dishes) {
    if (d.id == dishId) return d;
  }
  return null;
}

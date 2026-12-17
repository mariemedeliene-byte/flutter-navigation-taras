# flutter-navigation-taras

Практична робота 7 «Роутинг і навігація у Flutter» (Програмування для мобільних платформ, група alk43, Тарас Денис Миколайович).

**Номер у списку: 82; варіант 2 за циклом 1–5** (варіант = ((82 − 1) mod 5) + 1 = 2) - **«Доставка їжі»**.

Навігація - `go_router ^17.0.0` (`flutter pub add "go_router:^17.0.0"`); `Navigator.push` не використовується (виняток - діалоги). Дані тестові, у пам'яті, без мережі.

## Запуск

```
flutter pub get
flutter analyze
flutter test
flutter run
```

## Функціонал

- Вкладки «Ресторани», «Кошик», «Замовлення» (`StatefulShellRoute.indexedStack`, стан кожної вкладки зберігається).
- Список із 5 ресторанів, сортування за рейтингом або відстанню, меню ресторану, картка страви з кнопкою «У кошик».
- Оформлення замовлення - лише після входу; з порожнім кошиком недоступне.
- Екран вибору адреси доставки повертає адресу в кошик.
- «Замовлення» - `TabBar` «Активні / Виконані».

## Карта маршрутів

| Шлях | Екран | Захист |
|---|---|---|
| `/restaurants?sort=rating\|distance` | `RestaurantsScreen` (вкладка «Ресторани») | - |
| `/restaurants/:restaurantId` | `RestaurantScreen` (меню) | - |
| `/restaurants/:restaurantId/dish/:dishId` | `DishScreen` (кнопка «У кошик») | - |
| `/cart` | `CartScreen` (вкладка «Кошик») | - |
| `/orders` | `OrdersScreen` (вкладка «Замовлення», `TabBar`) | - |
| `/address` | `AddressScreen` (повертає адресу через `context.pop`) | - |
| `/checkout` | `CheckoutScreen` (поверх нижньої панелі, `parentNavigatorKey`, `PopScope` на формі коментаря) | потрібен вхід і непорожній кошик |
| `/login?from=...` | `LoginScreen` | - |
| будь-яка інша | `ErrorScreen` (`errorBuilder`) | - |

Де в коді:

- конфігурація - `lib/router.dart`; екрани - `lib/screens/`; моделі - `lib/models/`; стан - `lib/state/app_state.dart`;
- guard - `redirect` + `refreshListenable: appState`, дві умови для `/checkout`: немає входу -> `/login?from=/checkout`, порожній кошик -> `/restaurants`; після входу користувач повертається на `from`;
- результат екрана - `context.push<String>('/address')` -> `context.pop(address)` (`cart_screen.dart`, `address_screen.dart`);
- `PopScope` - `checkout_screen.dart` (вихід з незбереженим коментарем лише після підтвердження);
- параметр шляху - `:restaurantId`, `:dishId`; параметр запиту - `sort`.

## Deep link

Схема `food://app/...`. Налаштовано в `android/app/src/main/AndroidManifest.xml` (intent-filter) та `ios/Runner/Info.plist` (`CFBundleURLTypes`).

Android (пристрій/емулятор):

```
adb shell am start -a android.intent.action.VIEW -d "food://app/restaurants/2" ua.taras.flutter_navigation_taras
adb shell am start -a android.intent.action.VIEW -d "food://app/restaurants/2/dish/1" ua.taras.flutter_navigation_taras
adb shell am start -a android.intent.action.VIEW -d "food://app/restaurants?sort=distance" ua.taras.flutter_navigation_taras
```

iOS (симулятор):

```
xcrun simctl openurl booted "food://app/restaurants/2"
```

«Назад» після deep link на ресторан веде до списку ресторанів (ресторан - дочірній маршрут `/restaurants`).

## Що показати (чекліст)

- [ ] Страва, відкрита у вкладці «Ресторани», не зникає після переходу в «Кошик» і назад.
- [ ] Оформлення без входу -> `/login`, з порожнім кошиком (після входу) -> `/restaurants`: два різні перенаправлення.
- [ ] Обрана адреса з'являється в кошику після повернення.
- [ ] Deep link `food://app/restaurants/<id>` відкриває ресторан, «Назад» веде до списку.

Скриншоти або запис екрана (до 10 МБ) для кожного пункту - у каталозі [`docs/`](docs/) (див. `docs/README.md`).

## Скриншоти

Знімки зроблено на веб-збірці застосунку в Chrome (вікно 412x915, розмір смартфона): емулятор Android і пристрій не використовувалися. Адресного рядка в цьому режимі не видно, тому маршрут `/login` підтверджує текст «Для переходу на /checkout потрібен вхід».

| Екран | Файл |
| --- | --- |
| Список ресторанів (сортування за рейтингом) | ![Ресторани](docs/restaurants.png) |
| Меню ресторану | ![Меню](docs/restaurant-menu.png) |
| Страва | ![Страва](docs/dish.png) |
| Кошик (2 позиції, адресу не обрано) | ![Кошик](docs/cart.png) |
| Оформлення без входу: redirect на `/login` | ![Redirect на login](docs/login-redirect.png) |
| Оформлення після входу (адресу ще не обрано) | ![Checkout](docs/checkout.png) |
| Вибір адреси (результат повертається в кошик) | ![Адреса](docs/address.png) |
| Оформлення з адресою та коментарем | ![Checkout з коментарем](docs/checkout-comment.png) |
| Замовлення, вкладка «Активні» | ![Замовлення](docs/orders.png) |
| Замовлення, вкладка «Виконані» | ![Виконані](docs/orders-done.png) |

Не знято: deep link (`adb shell am start ... food://app/restaurants/2`), бо він потребує Android-пристрою або емулятора; redirect з порожнім кошиком на `/restaurants` окремо не знімався.

## Труднощі та їх розв'язання

- Після підтвердження замовлення кошик очищається, а `redirect` для `/checkout` при порожньому кошику веде на `/restaurants`, тому спершу виконується `context.go('/orders')`, а `placeOrder` викликається після кадру (`addPostFrameCallback`).
- Решта труднощів: [ДЕНИС: заповнити].

## Декларація використання ШІ

Відповідно до принципів академічної доброчесності зазначаю, що під час виконання роботи використовувався ШІ-асистент Claude (Anthropic) для: налагодження коду, пошуку довідкової інформації та форматування звітів і документації.

- Інструмент: Claude (Anthropic), через Claude Code.
- Мета: створення чернетки проєкту, коду варіанта 2 («Доставка їжі») і цього README за вимогами практичної 7.
- Запит (промпт): [ДЕНИС: заповнити]
- Що увійшло до роботи: код у `lib/`, `test/widget_test.dart`, налаштування deep link, текст README.
- Власне доопрацювання: [ДЕНИС: заповнити]

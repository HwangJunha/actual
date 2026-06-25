import 'package:actual/order/view/order_done_screen.dart';
import 'package:actual/restaurant/view/basket_screen.dart';
import 'package:actual/restaurant/view/restaurant_detail_screen.dart';
import 'package:actual/user/view/login_screen.dart';
import 'package:go_router/go_router.dart';

import '../../user/view/splash_screen.dart';
import '../view/root_tab.dart';

final routes = <RouteBase>[
  GoRoute(
    path: '/',
    name: RootTab.routeName,
    builder: (_, __) => const RootTab(),
    routes: [
      GoRoute(
        path: 'restaurant/:rid',
        name: RestaurantDetailScreen.routeName,
        builder: (_, state) {
          return RestaurantDetailScreen(id: state.pathParameters['rid']!);
        },
      ),
    ],
  ),
  GoRoute(
    path: '/basket',
    name: BasketScreen.routeName,
    builder: (_, state) {
      return BasketScreen();
    },
  ),
  GoRoute(
    path: '/order_done',
    name: OrderDoneScreen.routeName,
    builder: (_, state) {
      return OrderDoneScreen();
    },
  ),

  GoRoute(
    path: '/splash',
    name: SplashScreen.routeName,
    builder: (_, __) => const SplashScreen(),
  ),

  GoRoute(
    path: '/login',
    name: LoginScreen.routeName,
    builder: (_, __) => const LoginScreen(),
  ),
];

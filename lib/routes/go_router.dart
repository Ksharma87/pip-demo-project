import 'package:e_commerce_app/features/add_to_card/presentation/ui/card_page.dart';
import 'package:e_commerce_app/features/add_to_fav/presentation/ui/fav_card_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/presentation/ui/login_page.dart';
import '../features/home/presentation/home_page.dart';
import '../features/splash/presentation/ui/splash_page.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashPage()),
    GoRoute(path: '/login', builder: (context, state) => LoginPage()),
    GoRoute(path: '/home', builder: (context, state) => const HomePage()),
    GoRoute(path: '/card', builder: (context, state) => const CartPage()),
    GoRoute(path: '/fav', builder: (context, state) => const FavCartPage()),
  ],
);

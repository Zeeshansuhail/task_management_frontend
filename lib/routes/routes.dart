import 'package:go_router/go_router.dart';

import '../view/splash/splash.dart';


final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(), // Initial route
    ),
  ],
);

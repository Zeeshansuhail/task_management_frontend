// lib/router/app_router.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../model/service/local_db_service/shared_pref_service.dart';
import '../view/Login/login_page.dart';
import '../view/home/home.dart';
import '../view/splash/splash.dart';

class AppRouter {
  static final _sharedPrefService = SharedPrefService();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      // GoRoute(
      //   path: '/',
      //   name: 'splash',
      //   builder: (context, state) => const SplashScreen(),
      // ),
      // GoRoute(
      //   path: '/login',
      //   name: 'login',
      //   builder: (context, state) => LoginPage(),
      // ),
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
    ],
    redirect: (context, state) async {
      // final isAuthenticated = await _sharedPrefService.isTokenValid();
      // final isLoggingIn = state.uri.toString() == '/login';

      // // Redirect to home if authenticated and trying to access login
      // if (isAuthenticated && isLoggingIn) return '/home';

      // // Redirect to login if not authenticated and trying to access home
      // if (!isAuthenticated && state.uri.toString() == '/home') return '/login';

      // return null; // No redirection
    },
  );
}

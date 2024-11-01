import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/view/splash/widgets/app_logo.dart';
import 'package:task_management_frontend/view/splash/widgets/app_text.dart';

import '../../bloc/splash/splash_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  AnimationController? _fadeController;
  Animation<double>? _fadeAnimation;
  final SplashBloc splashBloc = SplashBloc();

  @override
  void initState() {
    super.initState();

    // Set up a fade animation (for fade-in/out)
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2), // Animation duration
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController!,
      curve: Curves.easeInOut,
    );

    // Start the fade-in animation
    _fadeController?.forward();
  }

  @override
  void dispose() {
    _fadeController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => SplashBloc()..add(StartSplash()),
        child: Scaffold(
          backgroundColor: context.resources.color.backgroundColor,
          body: BlocListener<SplashBloc, SplashState>(
            listener: (context, state) {
              if (state is SplashLoaded) {
                // Navigate to the next screen
                context.goNamed('login');
              }
            },
            child: FadeTransition(
              opacity: _fadeAnimation!,
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 55),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Expanded(child: AppLogo()), AppText()],
                ),
              ),
            ),
          ),
        ));
  }
}

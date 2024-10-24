import 'package:flutter/material.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return SizedBox(
      height: context.resources.screenHeight*0.75,
      child: Center(child: FlutterLogo(
        size: resource.dimension.logoSize),
        ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_management_frontend/core/strings.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

class AppText extends StatelessWidget {
  const AppText({super.key});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return Text(
      'Welcome $appName !',
      style: GoogleFonts.lato(
          color: resource.color.whiteColor,
          fontSize: resource.dimension.bigText,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.0,
          height: 1.0
          ),
    );
  }
}

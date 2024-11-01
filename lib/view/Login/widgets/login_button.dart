import 'package:flutter/material.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

class LoginButton extends StatelessWidget {
  final VoidCallback onPressed;

  const LoginButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return SizedBox(
      width: resource.screenHeight,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: resource.color.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.0),
          ),
          padding: const EdgeInsets.symmetric(vertical: 12.0),
        ),
        child: const Text(
          "sign In",
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  }
}

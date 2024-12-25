import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/view/home/home.dart';

class CustomAppbar extends StatelessWidget {
  final String title;
  final String currentScreen;
  final String previousScreen;

  const CustomAppbar(
      {super.key,
      required this.title,
      required this.currentScreen,
      required this.previousScreen});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(top: 5.0),
        child: AppBar(
          surfaceTintColor: resource.color.secondaryColor,
          backgroundColor: resource.color.secondaryColor,
          centerTitle: true,
          leading: IconButton(
              onPressed: () {
                context.goNamed(previousScreen);
              },
              icon: Icon(
                Icons.arrow_back_ios,
                color: resource.color.backgroundColor,
                size: 23,
              )),
          title: Text(
            title,
            style: resource.font.copyWith(
                color: resource.color.backgroundColor,
                fontSize: resource.dimension.bigText,
                fontWeight: FontWeight.bold),
          ),
          actions: [
            Container(
              padding: const EdgeInsets.all(6),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: resource.color.secondaryColor,
                boxShadow: [
                  const BoxShadow(color: Colors.white, offset: Offset(0, 0)),
                  BoxShadow(
                      color: Colors.grey.shade300,
                      offset: const Offset(0, 0),
                      spreadRadius: 1,
                      blurRadius: 1)
                ],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.notifications_outlined,
                color: resource.color.backgroundColor,
                size: 28,
              ),
            ),
            const SizedBox(
              width: 8,
            ),
          ],
        ),
      ),
    );
  }
}

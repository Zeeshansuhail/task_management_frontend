import 'package:flutter/material.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

import 'widgets/greeting_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return Scaffold(
        backgroundColor: resource.color.backgroundColor,
        body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: ListView(
              shrinkWrap: true,
              children: const [
                GreetingWidget(),
              ],
            )));
  }
}

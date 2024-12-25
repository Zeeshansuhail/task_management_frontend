import 'package:flutter/material.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

class SubTasks extends StatelessWidget {
  const SubTasks({super.key});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sub Tasks 🛠',
          style: resource.font.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: resource.dimension.defaultText),
        ),
        const SizedBox(
          height: 6,
        ),
      ],
    );
  }
}

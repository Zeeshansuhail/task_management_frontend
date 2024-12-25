import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/model/data_model/task/task_model.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

import '../../../res/Resources.dart';

class TaskTopBox extends StatelessWidget {
  final TaskData taskData;
  TaskTopBox({super.key, required this.taskData});
  final format = DateFormat('dd MMM yyyy');
  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Chip(
            backgroundColor: Colors.blue.shade800.withOpacity(0.2),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(45)),
            side: BorderSide.none,
            label: Text(
              taskData.task_priority.toString(),
              style: resource.font.copyWith(color: Colors.blue.shade900),
            )),
        const SizedBox(
          height: 2,
        ),
        Text(
          taskData.task_name.toString(),
          style: resource.font.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: resource.dimension.smallTitleText),
        ),
        const SizedBox(
          height: 8,
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: dateBox(
                  resource: resource,
                  format: format,
                  dateLable: 'Start date',
                  date: DateTime.parse(taskData.task_start_date.toString())),
            ),
            const SizedBox(
              width: 8,
            ),
            Expanded(
              child: dateBox(
                  resource: resource,
                  format: format,
                  dateLable: 'End date',
                  date: DateTime.parse(taskData.task_end_date.toString())),
            ),
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        Text(
          'Task Description 📝',
          style: resource.font.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: resource.dimension.defaultText),
        ),
        const SizedBox(
          height: 6,
        ),
        Text(
          taskData.task_description.toString(),
          style:
              resource.font.copyWith(fontSize: resource.dimension.mediumText),
        ),
        const SizedBox(
          height: 8,
        ),
        Divider(
          color: Colors.grey.shade200,
        ),
        const SizedBox(
          height: 8,
        ),
      ],
    );
  }
}

Widget dateBox(
    {required Resources resource,
    required DateFormat format,
    required String dateLable,
    required DateTime date}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
    decoration: BoxDecoration(
        color: Colors.grey.shade200.withOpacity(0.6),
        borderRadius: BorderRadius.circular(8)),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          Icons.date_range,
          color: resource.color.chipsColor,
          size: resource.dimension.iconMediumSize,
        ),
        const SizedBox(
          width: 5,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              dateLable,
              style: resource.font.copyWith(
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w900,
                  fontSize: resource.dimension.verySmallText),
            ),
            const SizedBox(
              height: 4,
            ),
            Text(
              format.format(date).toString(),
              style: resource.font.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: resource.dimension.mediumText),
            )
          ],
        )
      ],
    ),
  );
}

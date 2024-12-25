import 'package:flutter/material.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

import '../../../model/data_model/task/task_model.dart';
import '../../../res/Resources.dart';

class TaskControlStatus extends StatelessWidget {
  final TaskData taskData;
  const TaskControlStatus({super.key, required this.taskData});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Task Status ⏳',
                style: resource.font.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: resource.dimension.defaultText),
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: Row(
                children: [
                  statusBox(taskData.task_status.toString(), resource),
                  const SizedBox(
                    width: 4,
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.black,
                    weight: 2,
                    size: 25,
                  )
                ],
              ),
            )
          ],
        ),
        const SizedBox(height: 13),
        LinearProgressIndicator(
          value: int.parse(taskData.task_progress.toString()) / 100,
          color: taskData.task_status.toString() == 'In Progress'
              ? Colors.orange
              : taskData.task_status.toString() == 'Completed'
                  ? Colors.green
                  : Colors.grey.shade500,
          minHeight: 8,
          backgroundColor: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        const SizedBox(
          height: 5,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            taskData.task_status.toString() == 'In Progress' &&
                    ((taskData.task_progress ?? 0) >= 0 &&
                        (taskData.task_progress ?? 0) < 10)
                ? Text(
                    'Still not start ⏰',
                    style: resource.font.copyWith(
                        fontSize: resource.dimension.verySmallText,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade500),
                  )
                : taskData.task_status.toString() == 'In Progress' &&
                        ((taskData.task_progress ?? 0) >= 10 &&
                            (taskData.task_progress ?? 0) < 50)
                    ? Text(
                        'Still in progress ⏳',
                        style: resource.font.copyWith(
                            fontSize: resource.dimension.verySmallText,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade500),
                      )
                    : taskData.task_status.toString() == 'In Progress' &&
                            ((taskData.task_progress ?? 0) >= 50 &&
                                (taskData.task_progress ?? 0) < 99)
                        ? Text(
                            'Almost complete 🚀',
                            style: resource.font.copyWith(
                                fontSize: resource.dimension.verySmallText,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade500),
                          )
                        : taskData.task_status.toString() == 'Frozen'
                            ? Text(
                                'Pause the task 🤔',
                                style: resource.font.copyWith(
                                    fontSize: resource.dimension.verySmallText,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey.shade500),
                              )
                            : taskData.task_status.toString() == 'Completed'
                                ? Text(
                                    'Done 🎉',
                                    style: resource.font.copyWith(
                                        fontSize:
                                            resource.dimension.verySmallText,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.grey.shade500),
                                  )
                                : const SizedBox(),
            Text(
              "${(taskData.task_progress)}%",
              style: resource.font.copyWith(
                  fontSize: resource.dimension.verySmallText,
                  fontWeight: FontWeight.w600,
                  color: Colors.black45),
            )
          ],
        ),
        const SizedBox(
          height: 10,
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

Widget statusBox(String status, Resources resource) {
  return Container(
    height: 30,
    padding: const EdgeInsets.all(6.0),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.0),
        color: status == 'In Progress'
            ? Colors.orange
            : status == 'Completed'
                ? Colors.green
                : Colors.grey.shade500),
    alignment: Alignment.center,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          status == 'In Progress'
              ? Icons.hourglass_top
              : status == 'Completed'
                  ? Icons.check_circle
                  : Icons.close,
          size: 18,
          color: resource.color.secondaryColor,
        ),
        const SizedBox(
          width: 5,
        ),
        Text(
          status,
          style: resource.font.copyWith(
            fontSize: resource.dimension.smallText,
            fontWeight: FontWeight.w600,
            color: resource.color.secondaryColor,
            height: 1.0,
          ),
        )
      ],
    ),
  );
}

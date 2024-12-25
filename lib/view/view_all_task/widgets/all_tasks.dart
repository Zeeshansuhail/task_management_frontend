import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/model/data_model/task/task_model.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/res/Resources.dart';
import 'package:task_management_frontend/view/Login/widgets/login_form.dart';
import 'package:task_management_frontend/view_model/view_all_task_viewmodel.dart';

class AllTasks extends StatelessWidget {
  final List<TaskData> task;
  final ViewAllTaskViewmodel viewAllTaskViewmodel;
  const AllTasks(
      {super.key, required this.task, required this.viewAllTaskViewmodel});

  @override
  Widget build(BuildContext context) {
    const int displayLimit = 3;
    final resourse = context.resources;
    return task.isEmpty
        ? Center(
            child: Text(
              'Empty',
              style: resourse.font.copyWith(
                color: resourse.color.backgroundColor,
              ),
            ),
          )
        : ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: task.length,
            itemBuilder: (context, index) {
              final taskDataItem = task[index];
              final hasAdditional = viewAllTaskViewmodel.hasAddtional(
                  displayLimit, taskDataItem.task_working_members?.length ?? 0);
              final remainingCount =
                  viewAllTaskViewmodel.getRemainingImagesCount(displayLimit,
                      taskDataItem.task_working_members?.length ?? 0);

              return Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4),
                child: GestureDetector(
                  onTap: () {},
                  child: taskItem(
                    task: taskDataItem,
                    resource: resourse,
                    hasAdditional: hasAdditional,
                    remainingCount: remainingCount,
                    displayLimit: displayLimit,
                    memberImages: viewAllTaskViewmodel.getRandomImages(
                        displayLimit,
                        taskDataItem.task_working_members?.length ?? 0),
                  ),
                ),
              );
            });
  }
}

Widget taskItem({
  required TaskData task,
  required Resources resource,
  required bool hasAdditional,
  required int remainingCount,
  required int displayLimit,
  required List<String> memberImages,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
    decoration: BoxDecoration(boxShadow: const [
      BoxShadow(
          color: Colors.black12,
          spreadRadius: 1,
          blurRadius: 1,
          offset: Offset(0, 0)),
      BoxShadow(
          color: Colors.white,
          spreadRadius: 1,
          blurRadius: 1,
          offset: Offset(1, 1)),
    ], borderRadius: BorderRadius.circular(8), border: const Border()),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                task.task_name.toString(),
                style: resource.font.copyWith(
                    color: resource.color.backgroundColor,
                    fontWeight: FontWeight.bold,
                    fontSize: resource.dimension.mediumText,
                    overflow: TextOverflow.ellipsis,
                    height: 1),
                maxLines: 2,
              ),
            ),
            statusBox(task.task_status.toString(), resource),
          ],
        ),
        const SizedBox(
          height: 5,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: SizedBox(
                height: 40,
                child: assignMember(hasAdditional, displayLimit, remainingCount,
                    memberImages.length, memberImages, resource),
              ),
            ),
            Text(
              "🗓️ ${DateFormat('d MMMM, y').format(DateTime.now())}",
              style: resource.font.copyWith(
                  fontSize: resource.dimension.smallText,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade500,
                  overflow: TextOverflow.ellipsis),
            )
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: int.parse(task.task_progress.toString()) / 100,
          color: task.task_status.toString() == 'In Progress'
              ? Colors.orange
              : task.task_status.toString() == 'Completed'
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
            task.task_status.toString() == 'In Progress' &&
                    ((task.task_progress ?? 0) >= 0 &&
                        (task.task_progress ?? 0) < 10)
                ? Text(
                    'Still not start ⏰',
                    style: resource.font.copyWith(
                        fontSize: resource.dimension.verySmallText,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade500),
                  )
                : task.task_status.toString() == 'In Progress' &&
                        ((task.task_progress ?? 0) >= 10 &&
                            (task.task_progress ?? 0) < 50)
                    ? Text(
                        'Still in progress ⏳',
                        style: resource.font.copyWith(
                            fontSize: resource.dimension.verySmallText,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade500),
                      )
                    : task.task_status.toString() == 'In Progress' &&
                            ((task.task_progress ?? 0) >= 50 &&
                                (task.task_progress ?? 0) < 99)
                        ? Text(
                            'Almost complete 🚀',
                            style: resource.font.copyWith(
                                fontSize: resource.dimension.verySmallText,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade500),
                          )
                        : task.task_status.toString() == 'Frozen'
                            ? Text(
                                'Pause the task 🤔',
                                style: resource.font.copyWith(
                                    fontSize: resource.dimension.verySmallText,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey.shade500),
                              )
                            : task.task_status.toString() == 'Completed'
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
              "${(task.task_progress)}%",
              style: resource.font.copyWith(
                  fontSize: resource.dimension.verySmallText,
                  fontWeight: FontWeight.w600,
                  color: Colors.black45),
            )
          ],
        ),
      ],
    ),
  );
}

Widget statusBox(String status, Resources resource) {
  return Container(
    height: 28,
    padding: const EdgeInsets.all(5.0),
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

Widget priorityBox(String status, Resources resource) {
  return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4.0),
          color: status == 'High'
              ? Colors.red.shade400
              : status == 'Medium'
                  ? Colors.yellow.shade700
                  : Colors.blue.shade700),
      alignment: Alignment.center,
      child: Text(
        status,
        style: resource.font.copyWith(
          fontSize: resource.dimension.smallText,
          fontWeight: FontWeight.w600,
          color: resource.color.secondaryColor,
          height: 1.0,
        ),
      ));
}

Widget assignMember(bool hasAdditional, int displayLimit, int remainingCount,
    int membersLength, List<String> randomImages, Resources resource) {
  return Stack(
    clipBehavior: Clip.none,
    children: List.generate(
      hasAdditional ? displayLimit + 1 : membersLength,
      (index) {
        if (index < 3) {
          // Display the random image
          return Positioned(
            left: index * 22.0,
            child: CircleAvatar(
              radius: 16,
              child: Image.asset(
                randomImages[index],
                fit: BoxFit.cover,
              ),
            ),
          );
        } else if (index == displayLimit && hasAdditional) {
          return Positioned(
              left: index * 22.0,
              child: CircleAvatar(
                radius: 16,
                backgroundColor: resource.color.backgroundColor,
                child: Text(
                  '+$remainingCount',
                  style: resource.font.copyWith(
                    color: resource.color.secondaryColor,
                    fontSize: resource.dimension.mediumText,
                  ),
                ),
              ));
        } else {
          return Container();
        }
      },
    ),
  );
}

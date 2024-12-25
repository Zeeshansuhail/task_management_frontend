import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/model/data_model/task/task_model.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/view/home/home.dart';
import 'package:task_management_frontend/view_model/home_viewmodel.dart';

import '../../../model/data_model/user/user_model.dart';
import '../../../res/Resources.dart';

class CurrentTaskSection extends StatelessWidget {
  final HomeViewmodel homeViewmodel;
  final List<TaskData> tasks;
  final List<User> allUsers;
  final int userID;
  const CurrentTaskSection(
      {super.key,
      required this.homeViewmodel,
      required this.tasks,
      required this.allUsers,
      required this.userID});
  final int displayLimit = 3;

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;

    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 12.0),
                  child: Text(
                    "Current Tasks",
                    style: resource.font.copyWith(
                        fontSize: resource.dimension.bigText,
                        fontWeight: FontWeight.bold,
                        color: resource.color.whiteColor,
                        height: 1.0,
                        letterSpacing: 1.0),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.goNamed(
                      'view-all-task',
                      extra: {'allUser': allUsers},
                      pathParameters: {'userId': userID.toString()},
                    );
                  },
                  child: Row(
                    children: [
                      Text(
                        "See All",
                        style: resource.font.copyWith(
                          fontSize: resource.dimension.smallText,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade300,
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(
                        width: 3,
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                        color: Colors.grey.shade300,
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
              height: 180,
              width: resource.screenWidth,
              child: CarouselView(
                itemSnapping: true,
                shrinkExtent: resource.screenWidth * 0.8,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                itemExtent: resource.screenWidth * 0.8,
                children: List.generate(tasks.length, (index) {
                  final task = tasks[index];

                  final hasAdditional = homeViewmodel.hasAddtional(
                      displayLimit, task.task_working_members?.length ?? 0);
                  final remainingCount = homeViewmodel.getRemainingImagesCount(
                      displayLimit, task.task_working_members?.length ?? 0);

                  return taskCard(
                      title: task.task_name.toString(),
                      status: task.task_status.toString(),
                      priority: task.task_priority.toString(),
                      progress: int.parse(task.task_progress.toString()) / 100,
                      dueDate: task.task_end_date.toString(),
                      resource: resource,
                      members: homeViewmodel.getRandomImages(
                          displayLimit, task.task_working_members?.length ?? 0),
                      hasAdditional: hasAdditional,
                      remainingCount: remainingCount,
                      displayLimit: displayLimit);
                }),
                onTap: (value) {
                  context.goNamed(
                    'task-detail',
                    extra: {'allUser': allUsers, 'taskData': tasks[value]},
                    pathParameters: {'userId': userID.toString()},
                  );
                },
              )),
        ],
      ),
    );
  }
}

Widget taskCard({
  required String title,
  required String status,
  required String priority,
  required double progress,
  required String dueDate,
  required Resources resource,
  required List<String> members,
  required bool hasAdditional,
  required int remainingCount,
  required int displayLimit,
}) {
  return Card(
    margin: EdgeInsets.zero,
    surfaceTintColor: resource.color.whiteColor,
    color: resource.color.whiteColor,
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: statusBox(status, resource),
              ),
              priorityBox(priority, resource)
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            title,
            style: resource.font.copyWith(
                fontSize: resource.dimension.mediumText,
                fontWeight: FontWeight.bold,
                color: resource.color.backgroundColor,
                height: 1.0,
                overflow: TextOverflow.ellipsis),
            maxLines: 1,
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: assignMember(hasAdditional, displayLimit,
                        remainingCount, members.length, members, resource)),
                Text(
                  "🗓️ ${DateFormat('d MMM y').format(DateTime.now())}",
                  style: resource.font.copyWith(
                      fontSize: resource.dimension.smallText,
                      fontWeight: FontWeight.normal,
                      color: resource.color.backgroundColor,
                      overflow: TextOverflow.ellipsis),
                )
              ],
            ),
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: progress,
            color: status == 'In Progress'
                ? Colors.orange
                : status == 'Completed'
                    ? Colors.green
                    : Colors.grey.shade500,
            minHeight: 8,
            backgroundColor: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                status == 'In Progress'
                    ? 'Progress'
                    : status == 'Completed'
                        ? 'Done'
                        : 'Frozen',
                style: resource.font.copyWith(
                  fontSize: resource.dimension.verySmallText,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade700,
                ),
              ),
              Text(
                "${(progress * 100).round()}%",
                style: resource.font.copyWith(
                  fontSize: resource.dimension.verySmallText,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          )
        ],
      ),
    ),
  );
}

Widget statusBox(String status, Resources resource) {
  return Container(
    height: 30,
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
          size: 20,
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

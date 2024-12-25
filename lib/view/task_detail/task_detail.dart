import 'package:flutter/material.dart';
import 'package:task_management_frontend/model/data_model/task/task_model.dart';
import 'package:task_management_frontend/model/data_model/user/user_model.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/view/task_detail/widgets/task_attachments.dart';
import 'package:task_management_frontend/view_model/task_detail_viewmodel.dart';

import '../common/appbar.dart';
import 'widgets/sub_task.dart';
import 'widgets/task_control_status.dart';
import 'widgets/task_inviting_member.dart';
import 'widgets/task_top_box.dart';

class TaskDetail extends StatelessWidget {
  final TaskData taskData;
  final List<User> allUsers;
  final int userID;
  TaskDetail(
      {super.key,
      required this.taskData,
      required this.allUsers,
      required this.userID});
  final TaskDetailViewmodel viewModel = TaskDetailViewmodel();

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return Scaffold(
      backgroundColor: resource.color.secondaryColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(48),
          child: CustomAppbar(
            title: '',
            currentScreen: 'task-detail',
            previousScreen: 'home',
          )),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
                child: ListView(
              shrinkWrap: true,
              children: [
                TaskTopBox(
                  taskData: taskData,
                ),
                TaskControlStatus(
                  taskData: taskData,
                ),
                TaskInvitingMember(
                  taskDetailViewmodel: viewModel,
                  allUsers: allUsers,
                  selectedAllUser: taskData.task_working_members ?? <User>[],
                ),
                const SizedBox(
                  height: 15,
                ),
                Divider(
                  thickness: 8,
                  color: Colors.grey.shade200,
                ),
                const SizedBox(
                  height: 15,
                ),
                TaskAttachments(
                  taskAttachment: taskData.task_related != null ||
                          taskData.task_related.toString().trim() != ''
                      ? taskData.task_related.toString().split(',')
                      : [],
                ),
                const SizedBox(
                  height: 20,
                ),
                Divider(
                  thickness: 8,
                  color: Colors.grey.shade200,
                ),
                const SizedBox(
                  height: 15,
                ),
                const SubTasks(),
              ],
            )),
            // SizedBox(
            //   height: 45,
            //   width: resource.screenWidth,
            //   child: ElevatedButton(
            //       onPressed: () {},
            //       style: ElevatedButton.styleFrom(
            //           backgroundColor: resource.color.primaryColor,
            //           shape: RoundedRectangleBorder(
            //               borderRadius: BorderRadius.circular(4))),
            //       child: Text(
            //         'Submit Task',
            //         style: resource.font.copyWith(
            //             color: resource.color.secondaryColor,
            //             fontWeight: FontWeight.w600,
            //             fontSize: resource.dimension.defaultText),
            //       )),
            // )
          ],
        ),
      ),
    );
  }
}

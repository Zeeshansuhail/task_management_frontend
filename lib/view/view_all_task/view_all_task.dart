import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management_frontend/bloc/view_all_task/view_all_task_bloc.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/view_model/view_all_task_viewmodel.dart';

import '../../model/data_model/user/user_model.dart';
import '../../model/respository/task_respository.dart';
import '../../model/service/api_service/task_service.dart';
import '../../model/service/local_db_service/shared_pref_service.dart';
import '../common/appbar.dart';
import 'widgets/all_tasks.dart';
import 'widgets/filter_option.dart';

class ViewAllTask extends StatelessWidget {
  final List<User> allUsers;
  final int userID;
  ViewAllTask({super.key, required this.allUsers, required this.userID});
  final taskRespository = TaskRepository(TaskService());
  final ViewAllTaskViewmodel viewAllTaskViewmodel = ViewAllTaskViewmodel();
  final sharedPrefService = SharedPrefService();

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return BlocProvider(
        create: (_) => ViewAllTaskBloc(taskRespository, sharedPrefService),
        child: Scaffold(
          backgroundColor: resource.color.secondaryColor,
          appBar: const PreferredSize(
              preferredSize: Size.fromHeight(48),
              child: CustomAppbar(
                title: 'My tasks',
                currentScreen: 'view-all-task',
                previousScreen: 'home',
              )),
          body: BlocListener<ViewAllTaskBloc, ViewAllTaskState>(
              listener: (context, state) {
            // if (state is CreateTaskSuccess) {
            //   FocusScope.of(context).unfocus();
            //   AppSnackBars.snackBar(
            //       context: context, content: 'Task Created Success');
            //   context.goNamed('home');
            // } else if (state is CreateTaskFailure) {
            //   AppSnackBars.errorSnackBar(
            //       context: context, content: state.error);
            // }
          }, child: BlocBuilder<ViewAllTaskBloc, ViewAllTaskState>(
                  builder: (context, state) {
            return Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FilterOption(
                      viewAllTaskViewmodel: viewAllTaskViewmodel,
                      taskStatus: state.taskStatus,
                      taskCount:
                          state is AllTaskLoaded ? state.tasks.length : 0,
                    ),
                    if (state is AllTaskLoading) ...[
                      SizedBox(
                        height: resource.screenHeight * 0.8,
                        width: resource.screenWidth,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    ] else if (state is AllTaskError) ...[
                      SizedBox(
                          height: resource.screenHeight * 0.8,
                          width: resource.screenWidth,
                          child: Center(
                            child: Text(
                              state.message,
                              style: resource.font.copyWith(
                                  color: resource.color.backgroundColor),
                            ),
                          )),
                    ] else if (state is AllTaskLoaded) ...[
                      const SizedBox(
                        height: 8,
                      ),
                      Expanded(
                        child: SizedBox(
                          // height: resource.screenHeight * 0.8,
                          child: AllTasks(
                            task: state.tasks,
                            viewAllTaskViewmodel: viewAllTaskViewmodel,
                          ),
                        ),
                      )
                    ]
                  ]),
            );
          })),
        ));
  }
}

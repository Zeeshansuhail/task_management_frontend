import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/bloc/create_task/create_task_bloc.dart';
import 'package:task_management_frontend/model/respository/task_respository.dart';
import 'package:task_management_frontend/model/service/api_service/task_service.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import '../../core/snakbar.dart';
import '../../model/data_model/weak/weak_mode.dart';
import '../../model/service/local_db_service/shared_pref_service.dart';
import '../../view_model/create_task_viewmodel.dart';
import '../common/appbar.dart';
import '../common/today_times.dart';
import 'widgets/task_form.dart';

class CreateTaskScreen extends StatelessWidget {
  final List<WeakName> weak;
  final int userID;
  final CreateTaskViewModel viewModel = CreateTaskViewModel();
  final taskRespository = TaskRepository(TaskService());
  final sharedPrefService = SharedPrefService();

  CreateTaskScreen({super.key, required this.weak, required this.userID});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;

    return BlocProvider(
      create: (_) => CreateTaskBloc(taskRespository, sharedPrefService),
      child: Scaffold(
          backgroundColor: resource.color.secondaryColor,
          appBar: const PreferredSize(
              preferredSize: Size.fromHeight(48),
              child: CustomAppbar(
                title: 'Create Task',
                currentScreen: 'create-task',
                previousScreen: 'hoem',
              )),
          body: BlocListener<CreateTaskBloc, CreateTaskState>(
              listener: (context, state) {
            if (state is CreateTaskSuccess) {
              FocusScope.of(context).unfocus();
              AppSnackBars.snackBar(
                  context: context, content: 'Task Created Success');
              context.goNamed('home');
            } else if (state is CreateTaskFailure) {
              AppSnackBars.errorSnackBar(
                  context: context, content: state.error);
            }
          }, child: BlocBuilder<CreateTaskBloc, CreateTaskState>(
                  builder: (context, state) {
            final isAlertTask = state.isAlertTask;
            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TodayTimes(
                            weak: weak,
                            date:
                                '${DateFormat('dd MMM').format(DateTime.now().subtract(const Duration(days: 7)))} - ${DateFormat('dd MMM').format(DateTime.now())}',
                          ),
                          TaskForm(
                            viewModel: viewModel,
                            isTaskAlert: isAlertTask,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if ((state is CreateTaskLoading))
                  const CircularProgressIndicator(),
                if ((state is! CreateTaskLoading))
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    child: SizedBox(
                      width: resource.screenWidth,
                      height: 45,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: resource.color.primaryColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8))),
                        onPressed: () {
                          if (viewModel.validateInput()) {
                            final createTaskBloc =
                                context.read<CreateTaskBloc>();
                            viewModel.submitCreateTask(createTaskBloc, userID);
                          } else {
                            AppSnackBars.errorSnackBar(
                                context: context,
                                content: 'Please fill the required fields');
                          }
                        },
                        child: Text(
                          'Create Task',
                          style: resource.font.copyWith(
                              color: Colors.white,
                              fontSize: resource.dimension.mediumText),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          }))),
    );
  }

  // Builds the email input field
}

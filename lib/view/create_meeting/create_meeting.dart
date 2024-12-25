import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/bloc/create_task/create_task_bloc.dart';
import 'package:task_management_frontend/model/data_model/user/user_model.dart';
import 'package:task_management_frontend/model/respository/meeting_respository.dart';
import 'package:task_management_frontend/model/respository/task_respository.dart';
import 'package:task_management_frontend/model/service/api_service/meeting_service.dart';
import 'package:task_management_frontend/model/service/api_service/task_service.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import '../../bloc/create_meeting/create_meeting_bloc.dart';
import '../../core/snakbar.dart';
import '../../model/data_model/weak/weak_mode.dart';
import '../../model/service/local_db_service/shared_pref_service.dart';
import '../../view_model/create_meeting_viewmodel.dart';
import '../common/appbar.dart';
import '../common/today_times.dart';
import 'widgets/meeting_form.dart';

class CreateMeetingScreen extends StatelessWidget {
  final List<WeakName> weak;
  final List<User> allUsers;
  final int userID;
  final CreateMeetingViewModel viewModel = CreateMeetingViewModel();
  final meetingRespository = MeetingRespository(MeetingService());
  final taskRespository = TaskRepository(TaskService());
  final sharedPrefService = SharedPrefService();

  CreateMeetingScreen(
      {super.key,
      required this.weak,
      required this.userID,
      required this.allUsers});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;

    return BlocProvider(
      create: (_) => CreateMeetingBloc(meetingRespository, sharedPrefService),
      child: Scaffold(
          backgroundColor: resource.color.secondaryColor,
          appBar: const PreferredSize(
              preferredSize: Size.fromHeight(48),
              child: CustomAppbar(
                title: 'Create Meeting',
                currentScreen: 'create-meeting',
                previousScreen: 'home',
              )),
          body: BlocListener<CreateMeetingBloc, CreateMeetingState>(
              listener: (context, state) {
            if (state is CreateMeetingSuccess) {
              FocusScope.of(context).unfocus();
              AppSnackBars.snackBar(
                  context: context, content: 'Meeting Created Success');
              context.goNamed('home');
            } else if (state is CreateMeetingFailure) {
              AppSnackBars.errorSnackBar(
                  context: context, content: state.error);
            }
          }, child: BlocBuilder<CreateMeetingBloc, CreateMeetingState>(
                  builder: (context, state) {
            final isAlertTask = state.isAlertMeeting;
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
                          MeetingForm(
                            viewModel: viewModel,
                            isMeetingAlert: isAlertTask,
                            allUser: allUsers,
                            selectedUser: state.userData ?? <User>[],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if ((state is CreateMeetingLoading))
                  const CircularProgressIndicator(),
                if ((state is! CreateMeetingLoading))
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
                            final createMeetingBloc =
                                context.read<CreateMeetingBloc>();
                            viewModel.submitCreateMeeting(
                                createMeetingBloc, userID);
                          } else {
                            AppSnackBars.errorSnackBar(
                                context: context,
                                content: 'Please fill the required fields');
                          }
                        },
                        child: Text(
                          'Create Meeting',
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

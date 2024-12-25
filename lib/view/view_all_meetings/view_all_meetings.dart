import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management_frontend/bloc/view_all_meetings/view_all_meetings_bloc.dart';
import 'package:task_management_frontend/core/strings.dart';
import 'package:task_management_frontend/model/respository/meeting_respository.dart';
import 'package:task_management_frontend/model/service/api_service/meeting_service.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/view/view_all_meetings/widgets/all_meetings.dart';

import '../../model/data_model/user/user_model.dart';
import '../../model/service/local_db_service/shared_pref_service.dart';
import '../../view_model/view_all_meetings_viewmodel.dart';
import '../common/appbar.dart';
import 'widgets/filter_meetings.dart';

class ViewAllMeetings extends StatelessWidget {
  final List<User> allUsers;
  final int userID;
  ViewAllMeetings({super.key, required this.allUsers, required this.userID});
  final meetingRespository = MeetingRespository(MeetingService());
  final ViewAllMeetingsViewmodel viewAllMeetingsViewmodel =
      ViewAllMeetingsViewmodel();
  final sharedPrefService = SharedPrefService();

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return BlocProvider(
        create: (_) =>
            ViewAllMeetingsBloc(meetingRespository, sharedPrefService),
        child: Scaffold(
          backgroundColor: resource.color.secondaryColor,
          appBar: const PreferredSize(
              preferredSize: Size.fromHeight(48),
              child: CustomAppbar(
                title: 'My meetings',
                currentScreen: 'view-all-meeting',
                previousScreen: 'home',
              )),
          body: BlocListener<ViewAllMeetingsBloc, ViewAllMeetingsState>(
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
          }, child: BlocBuilder<ViewAllMeetingsBloc, ViewAllMeetingsState>(
                  builder: (context, state) {
            return Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FilterMeetings(
                      viewAllMeetingViewmodel: viewAllMeetingsViewmodel,
                      taskStatus: state.meetingStatus,
                      taskCount:
                          state is AllMeetingsLoaded ? state.meeting.length : 0,
                    ),
                    if (state is AllMeetingsLoading) ...[
                      SizedBox(
                        height: resource.screenHeight * 0.8,
                        width: resource.screenWidth,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    ] else if (state is AllMeetingsError) ...[
                      SizedBox(
                          height: resource.screenHeight * 0.8,
                          width: resource.screenWidth,
                          child: Center(
                              child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                ImagesPath.noMeetings,
                                fit: BoxFit.contain,
                              ),
                              Text(
                                'No ${state.meetingStatus} Available',
                                style: context.resources.font.copyWith(
                                    fontSize: resource.dimension.defaultText,
                                    height: 1,
                                    fontWeight: FontWeight.w600),
                              )
                            ],
                          ))),
                    ] else if (state is AllMeetingsLoaded) ...[
                      const SizedBox(
                        height: 8,
                      ),
                      Expanded(
                        child: SizedBox(
                          // height: resource.screenHeight * 0.8,
                          child: AllMeetings(
                            meeting: state.meeting,
                            viewAllMeetingsViewmodel: viewAllMeetingsViewmodel,
                            meetingStatus: state.meetingStatus,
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

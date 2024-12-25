import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:go_router/go_router.dart';
import 'package:task_management_frontend/bloc/home/home_bloc.dart';
import 'package:task_management_frontend/model/data_model/weak/weak_mode.dart';
import 'package:task_management_frontend/model/respository/meeting_respository.dart';
import 'package:task_management_frontend/model/respository/task_respository.dart';
import 'package:task_management_frontend/model/respository/user_respository.dart';
import 'package:task_management_frontend/model/service/api_service/meeting_service.dart';
import 'package:task_management_frontend/model/service/api_service/task_service.dart';
import 'package:task_management_frontend/model/service/api_service/user_service.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/view_model/home_viewmodel.dart';
import '../../core/snakbar.dart';
import '../../model/service/local_db_service/shared_pref_service.dart';
import 'widgets/current_task_section.dart';
import 'widgets/greeting_widget.dart';
import 'widgets/meeting_discussion_section.dart';
import 'widgets/meeting_section.dart';

class HomePage extends StatelessWidget {
  final HomeViewmodel homeViewmodel = HomeViewmodel();
  final sharedPrefService = SharedPrefService();
  final TaskRepository taskRepository = TaskRepository(TaskService());
  final UserRespository userRespository = UserRespository(UserService());
  final MeetingRespository meetingRespository =
      MeetingRespository(MeetingService());
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return BlocProvider(
      create: (_) => HomeBloc(taskRepository, meetingRespository,
          userRespository, sharedPrefService),
      child: Scaffold(
          backgroundColor: resource.color.backgroundColor,
          body: BlocListener<HomeBloc, HomeState>(
            listener: (context, state) {
              if (state is HomeError) {
                AppSnackBars.snackBar(context: context, content: state.message);
              } else if (state is HomeLoaded) {
                // Use this if any specific actions are needed after data is loaded
              }
            },
            child: BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is HomeError) {
                  return Center(
                    child: Expanded(
                      child: ListView(
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        physics: const BouncingScrollPhysics(),
                        children: [
                          const Icon(Icons.error, color: Colors.red, size: 50),
                          const SizedBox(height: 10),
                          Text(state.message,
                              style: const TextStyle(color: Colors.red)),
                          ElevatedButton(
                            onPressed: () {
                              context.read<HomeBloc>().add(const LoadTasks());
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                } else if (state is HomeLoaded) {
                  return SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: Stack(
                        clipBehavior: Clip.none,
                        fit: StackFit.loose,
                        children: [
                          // Background Section
                          Positioned(
                            top: 240,
                            child: Container(
                              width: resource.screenWidth,
                              height: resource.screenHeight,
                              color: Colors.grey[200],
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 16.0),
                                child: ListView(
                                  shrinkWrap: true,
                                  children: [
                                    SizedBox(
                                      height: resource.screenHeight * 0.36 -
                                          resource.screenHeight * 0.28,
                                    ),
                                    if (state.weakNames.isNotEmpty)
                                      MeetingsSection(
                                        weak: state.weakNames,
                                        todayMeeting: state.todayMeetings,
                                        allUsers: state.allUser,
                                        userID: state.user.first.id,
                                      ),
                                    if (state.startedMeetings.isNotEmpty)
                                      const SizedBox(height: 10),
                                    if (state.startedMeetings.isNotEmpty)
                                      MeetingDiscussionSection(
                                        title: 'Start Now ⏰',
                                        homeViewmodel: homeViewmodel,
                                        meetingData: state.startedMeetings,
                                      ),
                                    if (state.upcomingMeetings.isNotEmpty)
                                      const SizedBox(height: 10),
                                    if (state.upcomingMeetings.isNotEmpty)
                                      MeetingDiscussionSection(
                                        title: 'Upcoming meetings ⏰',
                                        homeViewmodel: homeViewmodel,
                                        meetingData: state.upcomingMeetings,
                                      ),
                                    SizedBox(
                                      height: resource.screenHeight * 0.38,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // Foreground Section
                          Column(
                            children: [
                              GreetingWidget(
                                user: state.user,
                                waitingTask: state.tasks.length,
                              ),
                              const SizedBox(height: 20),
                              CurrentTaskSection(
                                tasks: state.tasks,
                                homeViewmodel: homeViewmodel,
                                allUsers: state.allUser,
                                userID: state.user.first.id,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }
                return Container();
              },
            ),
          ),
          floatingActionButton:
              BlocSelector<HomeBloc, HomeState, List<WeakName>>(
                  selector: (state) {
            if (state is HomeLoaded) {
              return state.weakNames;
            }
            return []; // Default or empty data for initial state
          }, builder: (context, weakData) {
            return Padding(
                padding: const EdgeInsets.only(bottom: 25),
                child: SpeedDial(
                  activeIcon: Icons.add,
                  backgroundColor: resource.color.primaryColor,
                  animatedIcon: AnimatedIcons.menu_close,
                  animatedIconTheme: IconThemeData(
                    color: resource.color.secondaryColor,
                    size: resource.dimension.iconMediumSize,
                  ),
                  iconTheme:
                      IconThemeData(color: resource.color.secondaryColor),
                  spacing: 12,
                  spaceBetweenChildren: 12,
                  closeManually: true,
                  children: [
                    SpeedDialChild(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(45)),
                        child: Icon(
                          Icons.task,
                          size: resource.dimension.iconMediumSize,
                          color: resource.color.backgroundColor,
                        ),
                        label: 'Add Task',
                        labelStyle: resource.font.copyWith(),
                        backgroundColor: resource.color.secondaryColor,
                        onTap: () {
                          final user =
                              (context.read<HomeBloc>().state as HomeLoaded)
                                  .user;
                          context.goNamed(
                            'create-task',
                            extra: weakData,
                            pathParameters: {
                              'userId': user.first.id.toString()
                            },
                          );
                        }),
                    SpeedDialChild(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(45)),
                        child: Icon(
                          Icons.meeting_room,
                          size: resource.dimension.iconMediumSize,
                          color: resource.color.backgroundColor,
                        ),
                        label: 'Add Meeting',
                        labelStyle: resource.font.copyWith(),
                        backgroundColor: resource.color.secondaryColor,
                        onTap: () {
                          final user =
                              (context.read<HomeBloc>().state as HomeLoaded)
                                  .user;
                          final allUser =
                              (context.read<HomeBloc>().state as HomeLoaded)
                                  .allUser;
                          context.goNamed(
                            'create-meeting',
                            extra: {'weakNames': weakData, 'allUser': allUser},
                            pathParameters: {
                              'userId': user.first.id.toString()
                            },
                          );
                        })
                  ],
                  overlayColor: resource.color.backgroundColor.withOpacity(0.1),
                ));
          })),
    );
  }
}

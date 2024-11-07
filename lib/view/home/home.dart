import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/bloc/home/home_bloc.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/view_model/home_viewmodel.dart';
import 'widgets/current_task_section.dart';
import 'widgets/greeting_widget.dart';
import 'widgets/meeting_discussion_section.dart';
import 'widgets/meeting_section.dart';

class HomePage extends StatelessWidget {
  final HomeViewmodel homeViewmodel = HomeViewmodel();

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return BlocProvider(
      create: (_) => HomeBloc()
        ..add(LoadWeekData(
            month: DateFormat('MMMM').format(DateTime.now()),
            year: DateTime.now().year,
            weekNumber: 1)),
      child: Scaffold(
        backgroundColor: resource.color.backgroundColor,
        body: BlocListener<HomeBloc, HomeState>(
          listener: (context, state) {
            if (state is HomeLoaded) {
              // Use this if any specific actions are needed after data is loaded
            }
          },
          child: BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              return SafeArea(
                child: Stack(
                  children: [
                    // Background Section
                    Positioned(
                      top: resource.screenHeight * 0.36,
                      child: Container(
                        height: resource.screenHeight,
                        width: resource.screenWidth,
                        color: resource.color.secondaryColor,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            shrinkWrap: true,
                            children: [
                              SizedBox(
                                height: resource.screenHeight * 0.36 -
                                    resource.screenHeight * 0.28,
                              ),
                              if (state is HomeLoaded)
                                MeetingsSection(weak: state.weakNames),
                              const SizedBox(
                                height: 10,
                              ),
                              MeetingDiscussionSection(
                                title: 'Start Now ⏰',
                                homeViewmodel: homeViewmodel,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Foreground Section
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Column(
                        children: [
                          const GreetingWidget(),
                          const SizedBox(height: 25),
                          CurrentTaskSection(homeViewmodel: homeViewmodel),
                        ],
                      ),
                    ),
                    if (state is HomeInitial)
                      const Center(
                          child:
                              CircularProgressIndicator()), // Loading indicator
                    if (state is HomeError)
                      Center(
                          child: Text(state.message)), // Error message display
                  ],
                ),
              );
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(45)),
          backgroundColor: resource.color.primaryColor,
          elevation: 8,
          child: Center(
            child: Icon(
              Icons.add,
              color: resource.color.secondaryColor,
            ),
          ),
        ),
      ),
    );
  }
}

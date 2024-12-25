import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management_frontend/bloc/create_meeting/create_meeting_bloc.dart';
import 'package:task_management_frontend/bloc/create_task/create_task_bloc.dart';
import 'package:task_management_frontend/bloc/home/home_bloc.dart';
import 'package:task_management_frontend/bloc/login/login_bloc.dart';
import 'package:task_management_frontend/bloc/splash/splash_bloc.dart';
import 'package:task_management_frontend/bloc/view_all_task/view_all_task_bloc.dart';
import 'package:task_management_frontend/model/respository/meeting_respository.dart';
import 'package:task_management_frontend/model/respository/task_respository.dart';
import 'package:task_management_frontend/model/respository/user_respository.dart';
import 'package:task_management_frontend/model/service/api_service/auth_service.dart';
import 'package:task_management_frontend/model/service/api_service/meeting_service.dart';
import 'package:task_management_frontend/model/service/api_service/task_service.dart';
import 'package:task_management_frontend/model/service/api_service/user_service.dart';

import 'core/strings.dart';
import 'model/respository/login_repository.dart';
import 'model/service/local_db_service/shared_pref_service.dart';
import 'routes/routes.dart';

void main() {
  final loginRepository = LoginRepository(AuthService());
  final sharedPrefService = SharedPrefService();
  final taskRespository = TaskRepository(TaskService());
  final userRespository = UserRespository(UserService());
  final meetingRespository = MeetingRespository(MeetingService());

  runApp(MyApp(
    loginRepository: loginRepository,
    sharedPrefService: sharedPrefService,
    taskRepository: taskRespository,
    userRespository: userRespository,
    meetingRespository: meetingRespository,
  ));
}

class MyApp extends StatelessWidget {
  final LoginRepository loginRepository;
  final TaskRepository taskRepository;
  final UserRespository userRespository;
  final SharedPrefService sharedPrefService;
  final MeetingRespository meetingRespository;

  const MyApp(
      {super.key,
      required this.loginRepository,
      required this.sharedPrefService,
      required this.taskRepository,
      required this.userRespository,
      required this.meetingRespository});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SplashBloc>(
          create: (context) => SplashBloc(), // Provide SplashBloc here
        ),
        // Add other bloc providers here if necessary
        BlocProvider<LoginBloc>(
          create: (context) => LoginBloc(
              loginRepository, sharedPrefService), // Provide SplashBloc here
        ),
        BlocProvider<HomeBloc>(
          create: (context) => HomeBloc(taskRepository, meetingRespository,
              userRespository, sharedPrefService), // Provide SplashBloc here
        ),
        BlocProvider<CreateTaskBloc>(
          create: (context) => CreateTaskBloc(
              taskRepository, sharedPrefService), // Provide SplashBloc here
        ),
        BlocProvider<CreateMeetingBloc>(
          create: (context) => CreateMeetingBloc(
              meetingRespository, sharedPrefService), // Provide SplashBloc here
        ),
        BlocProvider<ViewAllTaskBloc>(
          create: (context) => ViewAllTaskBloc(
              taskRepository, sharedPrefService), // Provide SplashBloc here
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: AppRouter.router,
        title: appName,
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
      ),
    );
  }
}

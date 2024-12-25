// lib/router/app_router.dart
import 'package:go_router/go_router.dart';
import 'package:task_management_frontend/model/data_model/task/task_model.dart';
import 'package:task_management_frontend/model/data_model/user/user_model.dart';
import 'package:task_management_frontend/model/data_model/weak/weak_mode.dart';
import 'package:task_management_frontend/view/create_meeting/create_meeting.dart';
import 'package:task_management_frontend/view/view_all_meetings/view_all_meetings.dart';
import 'package:task_management_frontend/view/view_all_task/view_all_task.dart';
import '../model/service/local_db_service/shared_pref_service.dart';
import '../view/Login/login_page.dart';
import '../view/create_task/create_task.dart';
import '../view/home/home.dart';
import '../view/splash/splash.dart';
import '../view/task_detail/task_detail.dart';

class AppRouter {
  static final _sharedPrefService = SharedPrefService();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => LoginPage(),
      ),
      GoRoute(
          path: '/home',
          name: 'home',
          builder: (context, state) => HomePage(),
          routes: [
            GoRoute(
              name: 'view-all-task',
              path: '/view-all-task/:userId',
              builder: (context, state) {
                final userId = state.pathParameters['userId']!;
                final extra = state.extra
                    as Map<String, dynamic>; // `extra` is used for complex data
                return ViewAllTask(
                  allUsers: extra['allUser'] as List<User>,
                  userID: int.parse(userId.toString()),
                );
              },
            ),
            GoRoute(
              name: 'view-all-meetings',
              path: '/view-all-meetings/:userId',
              builder: (context, state) {
                final userId = state.pathParameters['userId']!;
                final extra = state.extra
                    as Map<String, dynamic>; // `extra` is used for complex data
                return ViewAllMeetings(
                  allUsers: extra['allUser'] as List<User>,
                  userID: int.parse(userId.toString()),
                );
              },
            ),
            GoRoute(
              name: 'task-detail',
              path: '/task-detail/:userId',
              builder: (context, state) {
                final userId = state.pathParameters['userId']!;
                final extra = state.extra
                    as Map<String, dynamic>; // `extra` is used for complex data
                return TaskDetail(
                   taskData: extra['taskData'] as TaskData,
                  allUsers: extra['allUser'] as List<User>,
                  userID: int.parse(userId.toString()),
                );
              },
            ),
          ]),
      GoRoute(
        name: 'create-task',
        path: '/create-task/:userId',
        builder: (context, state) {
          final userId = state.pathParameters['userId']!;
          final weakNames =
              state.extra as List<WeakName>; // `extra` is used for complex data
          return CreateTaskScreen(
            weak: weakNames,
            userID: int.parse(userId.toString()),
          );
        },
      ),
      GoRoute(
        name: 'create-meeting',
        path: '/create-meeting/:userId',
        builder: (context, state) {
          final userId = state.pathParameters['userId']!;
          final extra = state.extra
              as Map<String, dynamic>; // `extra` is used for complex data
          return CreateMeetingScreen(
            weak: extra['weakNames'] as List<WeakName>,
            allUsers: extra['allUser'] as List<User>,
            userID: int.parse(userId.toString()),
          );
        },
      ),
    ],
    redirect: (context, state) async {
      final isAuthenticated = await _sharedPrefService.isTokenValid();
      final isLoggingIn = state.uri.toString() == '/login';

      // Redirect to home if authenticated and trying to access login
      if (isAuthenticated && isLoggingIn) return '/home';

      // Redirect to login if not authenticated and trying to access home
      if (!isAuthenticated && state.uri.toString() == '/home') return '/login';

      return null; // No redirection
    },
  );
}

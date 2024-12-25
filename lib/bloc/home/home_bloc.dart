// home_bloc.dart
import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/model/data_model/meeting/meeting_model.dart';
import 'package:task_management_frontend/model/respository/meeting_respository.dart';
import 'package:task_management_frontend/model/respository/user_respository.dart';
import '../../model/data_model/task/task_model.dart';
import '../../model/data_model/user/user_model.dart';
import '../../model/data_model/weak/weak_mode.dart';
import '../../model/respository/task_respository.dart';
import '../../model/service/local_db_service/shared_pref_service.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final TaskRepository taskRepository;
  final MeetingRespository meetingRespository;
  final UserRespository userRespository;
  final SharedPrefService sharedPrefService;
  final List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ];

  List<User> user = [];
  List<User> allUser = [];
  List<TaskData> tasks = [];
  List<MeetingData> todayMeetings = [];
  List<MeetingData> startedMeetings = [];
  List<MeetingData> upcomingMeetings = [];
  List<WeakName> weakNames = [];

  HomeBloc(this.taskRepository, this.meetingRespository, this.userRespository,
      this.sharedPrefService)
      : super(HomeInitial()) {
    on<LoadInitially>(_onLoadInitially);
    on<LoadWeekData>(_onLoadWeekData);
    on<LoadTasks>(_onLoadTasks);
    on<LoadTodayMeeting>(_onLoadTodayMeeting);
    on<LoadStartedMeeting>(_onLoadStartedMeeting);
    on<LoadUpcomingMeeting>(_onLoadUpcomingMeeting);
    on<LoadUser>(_onLoadUser);
    on<LoadAllUser>(_onLoadAllUser);
    add(const LoadInitially());
  }

  FutureOr<void> _onLoadInitially(
      LoadInitially event, Emitter<HomeState> emit) async {
    emit(HomeLoading());

    add(LoadWeekData(
        month: DateFormat('MMMM').format(DateTime.now()),
        year: DateTime.now().year,
        weekNumber: 3));
    add(const LoadTasks()); // Automatically fetch tasks on init
    add(const LoadTodayMeeting());
    add(const LoadStartedMeeting());
    add(const LoadUpcomingMeeting());
    add(const LoadAllUser());
    await Future.delayed(const Duration(seconds: 1));
    add(const LoadUser());
  }

  FutureOr<void> _onLoadTasks(LoadTasks event, Emitter<HomeState> emit) async {
    // emit(HomeLoading());
    try {
      final token = await sharedPrefService.getAccessToken();
      final response =
          await taskRepository.fetchTasks(token.toString(), 'In Progress');
      tasks = response.task_data ?? [];
    } catch (error) {
      // emit(HomeError("Failed to load tasks: $error"));
    }
  }

  FutureOr<void> _onLoadTodayMeeting(
      LoadTodayMeeting event, Emitter<HomeState> emit) async {
    // emit(HomeLoading());
    try {
      final token = await sharedPrefService.getAccessToken();
      final response =
          await meetingRespository.fetchCurrentMeeting(token.toString());
      todayMeetings = response.meeting_data ?? <MeetingData>[];
    } catch (error) {
      // emit(HomeError("Failed to load tasks: $error"));
    }
  }

  FutureOr<void> _onLoadStartedMeeting(
      LoadStartedMeeting event, Emitter<HomeState> emit) async {
    // emit(HomeLoading());
    try {
      final token = await sharedPrefService.getAccessToken();
      final response =
          await meetingRespository.fetchStartedMeeting(token.toString());

      startedMeetings = response.meeting_data ?? <MeetingData>[];
    } catch (error) {
      // print(error.toString());
      // emit(HomeError("Failed to load tasks: $error"));
    }
  }

  FutureOr<void> _onLoadUpcomingMeeting(
      LoadUpcomingMeeting event, Emitter<HomeState> emit) async {
    // emit(HomeLoading());
    try {
      final token = await sharedPrefService.getAccessToken();
      final response =
          await meetingRespository.fetchUpcomingMeeting(token.toString());

      upcomingMeetings = response.meeting_data ?? <MeetingData>[];
    } catch (error) {
      // emit(HomeError("Failed to load tasks: $error"));
    }
  }

  FutureOr<void> _onLoadUser(LoadUser event, Emitter<HomeState> emit) async {
    // emit(HomeLoading());
    try {
      final token = await sharedPrefService.getAccessToken();
      final response = await userRespository.fetchUser(token.toString());
      user = response.user_data;
      emit(HomeLoaded(
          user: user,
          allUser: allUser,
          tasks: tasks,
          todayMeetings: todayMeetings,
          startedMeetings: startedMeetings,
          upcomingMeetings: upcomingMeetings,
          weakNames: weakNames));
    } catch (error) {
      emit(HomeError("Internet issues: $error"));
    }
  }

  FutureOr<void> _onLoadAllUser(
      LoadAllUser event, Emitter<HomeState> emit) async {
    // emit(HomeLoading());
    try {
      final token = await sharedPrefService.getAccessToken();
      final response = await userRespository.fetchAllUser(token.toString());
      allUser = response.user_data;
    } catch (error) {}
  }

  FutureOr<void> _onLoadWeekData(
      LoadWeekData event, Emitter<HomeState> emit) async {
    // emit(HomeLoading());

    print("${event.month}, ${event.year}, ${event.weekNumber}");
    final weekData = getWeekData(event.month, event.year, event.weekNumber);

    print(weekData.length);
    if (weekData.isEmpty) {
      emit(const HomeError("No data available for the selected week."));
    } else {
      // final existingState =
      //     state is HomeLoaded ? state as HomeLoaded : const HomeLoaded();
      weakNames = weekData;
    }
  }

  List<WeakName> getWeekData(String month, int year, int weekNumber) {
    int daysInMonth = getDaysInMonth(month, year);
    int startDay = (weekNumber - 1) * 7 + 1;
    if (startDay > daysInMonth) return [];
    int endDay = startDay + 6;
    endDay = endDay > daysInMonth ? daysInMonth : endDay;

    return List.generate(
      endDay - startDay + 1,
      (index) {
        DateTime date =
            DateTime(year, months.indexOf(month) + 1, startDay + index);
        return WeakName(
          name: 'Day ${index + 1}',
          date: date,
          isSelected: DateTime.now().day == date.day &&
              DateTime.now().month == date.month &&
              DateTime.now().year == date.year,
        );
      },
    );
  }

  int getDaysInMonth(String month, int year) {
    switch (month) {
      case 'January':
      case 'March':
      case 'May':
      case 'July':
      case 'August':
      case 'October':
      case 'December':
        return 31;
      case 'April':
      case 'June':
      case 'September':
      case 'November':
        return 30;
      case 'February':
        return (year % 4 == 0 && (year % 100 != 0 || year % 400 == 0))
            ? 29
            : 28;
      default:
        return 0;
    }
  }
}

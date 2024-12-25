// home_event.dart
part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class LoadInitially extends HomeEvent {
  const LoadInitially();
}

class LoadTasks extends HomeEvent {
  const LoadTasks();
}

class LoadTodayMeeting extends HomeEvent {
  const LoadTodayMeeting();
}

class LoadStartedMeeting extends HomeEvent {
  const LoadStartedMeeting();
}

class LoadUpcomingMeeting extends HomeEvent {
  const LoadUpcomingMeeting();
}

class LoadUser extends HomeEvent {
  const LoadUser();
}

class LoadAllUser extends HomeEvent {
  const LoadAllUser();
}

class LoadWeekData extends HomeEvent {
  final String month;
  final int year;
  final int weekNumber;

  const LoadWeekData({
    required this.month,
    required this.year,
    required this.weekNumber,
  });

  @override
  List<Object> get props => [month, year, weekNumber];
}



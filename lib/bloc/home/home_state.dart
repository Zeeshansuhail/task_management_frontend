// home_state.dart
part of 'home_bloc.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<User> user;
  final List<User> allUser;
  final List<TaskData> tasks;
  final List<MeetingData> todayMeetings;
  final List<MeetingData> startedMeetings;
  final List<MeetingData> upcomingMeetings;
  final List<WeakName> weakNames;

  const HomeLoaded({
    this.tasks = const [],
    this.todayMeetings = const [],
    this.startedMeetings = const [],
    this.upcomingMeetings = const [],
    this.weakNames = const [],
    this.user = const [],
    this.allUser = const [],
  });

  @override
  List<Object> get props => [
        weakNames,
        tasks,
        todayMeetings,
        startedMeetings,
        upcomingMeetings,
        user,
        allUser
      ];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}

// home_event.dart
part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class LoadTasks extends HomeEvent {
  const LoadTasks();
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

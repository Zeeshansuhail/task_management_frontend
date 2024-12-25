part of 'view_all_meetings_bloc.dart';

abstract class ViewAllMeetingsEvent extends Equatable {
  const ViewAllMeetingsEvent();

  @override
  List<Object> get props => [];
}

class LoadStartedMeetings extends ViewAllMeetingsEvent {
  final String meetingStatus;
  const LoadStartedMeetings({required this.meetingStatus});
}

class LoadUpcomingMeetings extends ViewAllMeetingsEvent {
  final String meetingStatus;
  const LoadUpcomingMeetings({required this.meetingStatus});
}

class SwitchFilterEvent extends ViewAllMeetingsEvent {
  final String meetingStatus;
  const SwitchFilterEvent({required this.meetingStatus});
}

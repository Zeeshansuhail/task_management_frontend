part of 'view_all_meetings_bloc.dart';

abstract class ViewAllMeetingsState extends Equatable {
  final String meetingStatus;

  const ViewAllMeetingsState({this.meetingStatus = 'Started Meetings'});

  @override
  List<Object> get props => [meetingStatus];
}

class AllMeetingsInitial extends ViewAllMeetingsState {
  const AllMeetingsInitial() : super(meetingStatus: 'Started Meetings');
}

class AllMeetingsLoading extends ViewAllMeetingsState {
  const AllMeetingsLoading({required super.meetingStatus});
}

class AllMeetingsLoaded extends ViewAllMeetingsState {
  final List<MeetingData> meeting;
  const AllMeetingsLoaded({
    required super.meetingStatus,
    this.meeting = const [],
  });

  @override
  List<Object> get props => [
        meeting,
      ];
}

class AllMeetingsError extends ViewAllMeetingsState {
  final String message;

  const AllMeetingsError({required this.message, required super.meetingStatus});

  @override
  List<Object> get props => [message];
}

class SwitchFilterOption extends ViewAllMeetingsState {
  const SwitchFilterOption({required super.meetingStatus});
}

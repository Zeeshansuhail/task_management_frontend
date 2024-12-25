part of 'create_meeting_bloc.dart';

abstract class CreateMeetingEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CreateMeetingSubmitted extends CreateMeetingEvent {
  final MeetingData meetingData;

  CreateMeetingSubmitted(this.meetingData);

  @override
  List<Object?> get props => [meetingData];
}

class InvitingMember extends CreateMeetingEvent {
  final User user;
  InvitingMember(this.user);
}

class ToggleAlertMeeting extends CreateMeetingEvent {
  final bool isAlertMeeting;

  ToggleAlertMeeting(this.isAlertMeeting);
}
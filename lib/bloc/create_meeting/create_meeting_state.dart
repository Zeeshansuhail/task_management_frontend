part of 'create_meeting_bloc.dart';

abstract class CreateMeetingState extends Equatable {
  final bool isAlertMeeting;
  final List<User>? userData;

  const CreateMeetingState({this.isAlertMeeting = false, this.userData});
  @override
  List<Object?> get props => [];
}

class CreateMeetingInitial extends CreateMeetingState {
  CreateMeetingInitial() : super(userData: <User>[]);
}

class CreateMeetingLoading extends CreateMeetingState {
  const CreateMeetingLoading({required super.userData});
}

class CreateMeetingSuccess extends CreateMeetingState {
  final MeetingData meetingData;

  const CreateMeetingSuccess(this.meetingData, {required super.userData});

  @override
  List<Object?> get props => [meetingData];
}

class CreateMeetingFailure extends CreateMeetingState {
  final String error;

  const CreateMeetingFailure(
      {required this.error, super.isAlertMeeting, super.userData});

  @override
  List<Object?> get props => [error];
}

class MeetingAlertToggled extends CreateMeetingState {
  const MeetingAlertToggled(
      {required super.isAlertMeeting, required super.userData});
}

class InvitingMembersState extends CreateMeetingState {
  final List<User> invitedUsers;

  const InvitingMembersState({
    required super.isAlertMeeting,
    required super.userData,
    required this.invitedUsers,
  });

  InvitingMembersState copyWith({
    List<User>? invitedUsers,
  }) {
    return InvitingMembersState(
      isAlertMeeting: isAlertMeeting,
      userData: userData,
      invitedUsers: invitedUsers ?? this.invitedUsers,
    );
  }
}
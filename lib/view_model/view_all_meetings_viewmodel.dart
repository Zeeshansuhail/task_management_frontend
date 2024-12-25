import 'dart:math';

import '../bloc/view_all_meetings/view_all_meetings_bloc.dart';
import '../core/strings.dart';

class ViewAllMeetingsViewmodel {
  List<String> filterOptionsList = ['Started Meetings', 'Upcoming Meetings'];

  List<String> getRandomImages(int count, int membersLength) {
    final random = Random();
    final Set<String> selectedImages = {};

    // Select 'count' random images without duplicates
    while (selectedImages.length < count &&
        selectedImages.length < membersLength) {
      selectedImages.add(ImagesPath.memberAvatarPaths[
          random.nextInt(ImagesPath.memberAvatarPaths.length) + 0]);
    }

    return selectedImages.toList();
  }

  int getRemainingImagesCount(int displayLimit, int membersLength) {
    return membersLength > displayLimit ? membersLength - displayLimit : 0;
  }

  bool hasAddtional(int displayLimit, int membersLength) {
    final int remainingCount =
        getRemainingImagesCount(displayLimit, membersLength);
    final bool hasAdditional = remainingCount > 0;
    return hasAdditional;
  }

  void filterStartedMeetings(
      ViewAllMeetingsBloc viewAllMeetingsBloc, String status) {
    viewAllMeetingsBloc.add(LoadStartedMeetings(meetingStatus: status));
  }

  void filterUpcomingMeetings(
      ViewAllMeetingsBloc viewAllMeetingsBloc, String status) {
    viewAllMeetingsBloc.add(LoadUpcomingMeetings(meetingStatus: status));
  }
}

import 'dart:math';

import 'package:task_management_frontend/bloc/view_all_task/view_all_task_bloc.dart';

import '../core/strings.dart';

class ViewAllTaskViewmodel {
  List<String> filterOptionList = ['All', 'In Progress', 'Frozen', 'Completed'];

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

  void filterTask(ViewAllTaskBloc viewAllTaskBloc, String status) {
    viewAllTaskBloc.add(LoadAllTasks(taskStatus: status));
  }
}

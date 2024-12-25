import 'dart:math';

import '../core/strings.dart';

class TaskDetailViewmodel {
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
}

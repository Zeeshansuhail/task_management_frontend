import 'package:flutter/material.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

import '../../../res/Resources.dart';
import '../../../view_model/home_viewmodel.dart';

class MeetingDiscussionSection extends StatelessWidget {
  final String title;
  final HomeViewmodel homeViewmodel;

  const MeetingDiscussionSection(
      {super.key, required this.title, required this.homeViewmodel});
  final int displayLimit = 3;
  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    final hasAdditional = homeViewmodel.hasAddtional(displayLimit, 5);
    final remainingCount =
        homeViewmodel.getRemainingImagesCount(displayLimit, 5);

    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              title,
              style: resource.font.copyWith(
                  fontSize: resource.dimension.verySmallTitleText,
                  fontWeight: FontWeight.bold,
                  color: resource.color.backgroundColor,
                  height: 1.0,
                  letterSpacing: 1.0),
            ),
            const SizedBox(
              height: 10,
            ),
            discussionBox(
                duration: '🕗 9:00 am - 10:00 am',
                discussionTitle: 'New Project Discussion',
                invitingMembers: 4,
                joinLink: '',
                resource: resource,
                members: homeViewmodel.getRandomImages(displayLimit, 5),
                hasAdditional: hasAdditional,
                remainingCount: remainingCount,
                displayLimit: displayLimit)
          ],
        ));
  }

  Widget discussionBox({
    required String duration,
    required String discussionTitle,
    required int invitingMembers,
    required String joinLink,
    required Resources resource,
    required List<String> members,
    required bool hasAdditional,
    required int remainingCount,
    required int displayLimit,
  }) {
    return SizedBox(
      width: resource.screenWidth,
      child: ListView.builder(
          itemCount: 1,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          scrollDirection: Axis.vertical,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  duration,
                                  style: resource.font.copyWith(
                                    fontSize: resource.dimension.smallText,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey,
                                    height: 1.0,
                                  ),
                                ),
                                const SizedBox(
                                  height: 8,
                                ),
                                Text(
                                  discussionTitle,
                                  style: resource.font.copyWith(
                                      fontSize: resource.dimension.defaultText,
                                      fontWeight: FontWeight.bold,
                                      color: resource.color.backgroundColor,
                                      height: 1.0,
                                      overflow: TextOverflow.ellipsis,
                                      letterSpacing: 1.0),
                                  maxLines: 1,
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.more_horiz,
                            color: Colors.grey,
                            size: 25,
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Divider(
                        color: Colors.grey.shade300,
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Text(
                        '$invitingMembers Inviting Members',
                        style: resource.font.copyWith(
                          fontSize: resource.dimension.verySmallText,
                          fontWeight: FontWeight.bold,
                          color: Colors.black54,
                          height: 1.0,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            height: 1,
                            width: 100,
                            child: assignMember(
                                hasAdditional,
                                displayLimit,
                                remainingCount,
                                members.length,
                                members,
                                resource),
                          ),
                          SizedBox(
                            width: 80,
                            height: 35,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.all(4),
                                  backgroundColor: resource.color.buttonColor),
                              child: Text(
                                'Join now',
                                style: resource.font.copyWith(
                                  fontSize: resource.dimension.verySmallText,
                                  fontWeight: FontWeight.w600,
                                  color: resource.color.secondaryColor,
                                  height: 1.0,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            );
          }),
    );
  }
}

Widget assignMember(bool hasAdditional, int displayLimit, int remainingCount,
    int membersLength, List<String> randomImages, Resources resource) {
  return Stack(
    clipBehavior: Clip.none,
    children: List.generate(
      hasAdditional ? displayLimit + 1 : membersLength,
      (index) {
        if (index < 3) {
          // Display the random image
          return Positioned(
            left: index * 22.0,
            child: CircleAvatar(
              radius: 16,
              child: Image.asset(
                randomImages[index],
                fit: BoxFit.cover,
              ),
            ),
          );
        } else if (index == displayLimit && hasAdditional) {
          return Positioned(
              left: index * 22.0,
              child: CircleAvatar(
                radius: 16,
                backgroundColor: resource.color.backgroundColor,
                child: Text(
                  '+$remainingCount',
                  style: resource.font.copyWith(
                    color: resource.color.secondaryColor,
                    fontSize: resource.dimension.mediumText,
                  ),
                ),
              ));
        } else {
          return Container();
        }
      },
    ),
  );
}

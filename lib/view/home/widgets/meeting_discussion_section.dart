import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/model/data_model/meeting/meeting_model.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

import '../../../res/Resources.dart';
import '../../../view_model/home_viewmodel.dart';

class MeetingDiscussionSection extends StatelessWidget {
  final String title;
  final HomeViewmodel homeViewmodel;
  final List<MeetingData> meetingData;

  MeetingDiscussionSection(
      {super.key,
      required this.title,
      required this.homeViewmodel,
      required this.meetingData});
  final int displayLimit = 3;
  final DateFormat format = DateFormat('yyyy-MM-dd');
  @override
  Widget build(BuildContext context) {
    final resource = context.resources;

    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                title,
                style: resource.font.copyWith(
                    fontSize: resource.dimension.verySmallTitleText,
                    fontWeight: FontWeight.bold,
                    color: resource.color.backgroundColor,
                    height: 1.0,
                    letterSpacing: 1.0),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                  width: resource.screenWidth,
                  child: ListView.builder(
                      itemCount:
                          meetingData.length >= 3 ? 3 : meetingData.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      itemBuilder: (context, index) {
                        final hasAdditional = homeViewmodel.hasAddtional(
                            displayLimit,
                            meetingData[index]
                                    .meeting_inviting_member
                                    ?.length ??
                                0);
                        final remainingCount =
                            homeViewmodel.getRemainingImagesCount(
                                displayLimit,
                                meetingData[index]
                                        .meeting_inviting_member
                                        ?.length ??
                                    0);
                        final meeting = meetingData[index];
                        final startDate = format.format(
                            meeting.meeting_start_date ?? DateTime.now());
                        final endDate = format
                            .format(meeting.meeting_end_date ?? DateTime.now());

                        return discussionBox(
                            duration:
                                '🕗  ${DateFormat('h:mm a').format(DateTime.parse('${startDate}T${meeting.meeting_start_time}'))} - ${DateFormat('h:mm a').format(DateTime.parse('${endDate}T${meeting.meeting_end_time}'))}',
                            discussionTitle: meeting.meeting_title.toString(),
                            invitingMembers: meetingData[index]
                                    .meeting_inviting_member
                                    ?.length ??
                                0,
                            joinLink: meeting.meeting_link.toString(),
                            resource: resource,
                            members: homeViewmodel.getRandomImages(
                                displayLimit,
                                meetingData[index]
                                        .meeting_inviting_member
                                        ?.length ??
                                    0),
                            hasAdditional: hasAdditional,
                            remainingCount: remainingCount,
                            displayLimit: displayLimit);
                      })),
            )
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade300.withOpacity(0.8),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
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
                color: Colors.grey.shade400,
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
                    child: assignMember(hasAdditional, displayLimit,
                        remainingCount, members.length, members, resource),
                  ),
                  SizedBox(
                    height: 35,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 20),
                          backgroundColor: resource.color.buttonColor),
                      child: Text(
                        title == 'Upcoming meetings ⏰'
                            ? 'Schudule meeting'
                            : 'Join now',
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

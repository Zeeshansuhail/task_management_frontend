import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/model/data_model/meeting/meeting_model.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

import '../../../res/Resources.dart';
import '../../../view_model/view_all_meetings_viewmodel.dart';

class AllMeetings extends StatelessWidget {
  final List<MeetingData> meeting;
  final String meetingStatus;
  final ViewAllMeetingsViewmodel viewAllMeetingsViewmodel;
  const AllMeetings(
      {super.key,
      required this.meeting,
      required this.viewAllMeetingsViewmodel,
      required this.meetingStatus});

  @override
  Widget build(BuildContext context) {
    const int displayLimit = 3;
    final resourse = context.resources;
    return meeting.isEmpty
        ? Center(
            child: Text(
              'Empty',
              style: resourse.font.copyWith(
                color: resourse.color.backgroundColor,
              ),
            ),
          )
        : ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: meeting.length,
            itemBuilder: (context, index) {
              final meetingDataItem = meeting[index];
              final hasAdditional = viewAllMeetingsViewmodel.hasAddtional(
                  displayLimit,
                  meetingDataItem.meeting_inviting_member?.length ?? 0);
              final remainingCount =
                  viewAllMeetingsViewmodel.getRemainingImagesCount(displayLimit,
                      meetingDataItem.meeting_inviting_member?.length ?? 0);

              return Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4),
                child: GestureDetector(
                  onTap: () {},
                  child: meetingItem(
                      meeting: meetingDataItem,
                      resource: resourse,
                      hasAdditional: hasAdditional,
                      remainingCount: remainingCount,
                      displayLimit: displayLimit,
                      memberImages: viewAllMeetingsViewmodel.getRandomImages(
                          displayLimit,
                          meetingDataItem.meeting_inviting_member?.length ?? 0),
                      meetingStatus: meetingStatus),
                ),
              );
            });
  }
}

Widget meetingItem(
    {required MeetingData meeting,
    required Resources resource,
    required bool hasAdditional,
    required int remainingCount,
    required int displayLimit,
    required List<String> memberImages,
    required String meetingStatus}) {
  final DateFormat format = DateFormat('yyyy-MM-dd');

  final startDate = format.format(meeting.meeting_start_date ?? DateTime.now());
  final endDate = format.format(meeting.meeting_end_date ?? DateTime.now());

  return Container(
    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
    decoration: BoxDecoration(boxShadow: const [
      BoxShadow(
          color: Colors.black26,
          spreadRadius: 1,
          blurRadius: 1,
          offset: Offset(1, 1)),
      BoxShadow(
          color: Colors.white,
          spreadRadius: 1,
          blurRadius: 1,
          offset: Offset(1, 1)),
    ], borderRadius: BorderRadius.circular(8), border: const Border()),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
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
                      '🕗  ${DateFormat('h:mm a').format(DateTime.parse('${startDate}T${meeting.meeting_start_time}'))} - ${DateFormat('h:mm a').format(DateTime.parse('${endDate}T${meeting.meeting_end_time}'))}',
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
                      meeting.meeting_title.toString(),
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
              // const Icon(
              //   Icons.more_horiz,
              //   color: Colors.grey,
              //   size: 25,
              // )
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
            '${memberImages.length} Inviting Members',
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
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: assignMember(
                      hasAdditional,
                      displayLimit,
                      remainingCount,
                      memberImages.length,
                      memberImages,
                      resource),
                ),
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
                    meetingStatus == 'Upcoming meetings'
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
          ),
        ],
      ),
    ),
  );
}

Widget statusBox(String status, Resources resource) {
  return Container(
    height: 28,
    padding: const EdgeInsets.all(5.0),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.0),
        color: status == 'In Progress'
            ? Colors.orange
            : status == 'Completed'
                ? Colors.green
                : Colors.grey.shade500),
    alignment: Alignment.center,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          status == 'In Progress'
              ? Icons.hourglass_top
              : status == 'Completed'
                  ? Icons.check_circle
                  : Icons.close,
          size: 18,
          color: resource.color.secondaryColor,
        ),
        const SizedBox(
          width: 5,
        ),
        Text(
          status,
          style: resource.font.copyWith(
            fontSize: resource.dimension.smallText,
            fontWeight: FontWeight.w600,
            color: resource.color.secondaryColor,
            height: 1.0,
          ),
        )
      ],
    ),
  );
}

Widget priorityBox(String status, Resources resource) {
  return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4.0),
          color: status == 'High'
              ? Colors.red.shade400
              : status == 'Medium'
                  ? Colors.yellow.shade700
                  : Colors.blue.shade700),
      alignment: Alignment.center,
      child: Text(
        status,
        style: resource.font.copyWith(
          fontSize: resource.dimension.smallText,
          fontWeight: FontWeight.w600,
          color: resource.color.secondaryColor,
          height: 1.0,
        ),
      ));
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

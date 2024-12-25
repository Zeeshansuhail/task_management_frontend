import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/model/data_model/meeting/meeting_model.dart';
import 'package:task_management_frontend/model/data_model/weak/weak_mode.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/res/Resources.dart';

import '../../../model/data_model/user/user_model.dart';
// import 'meeting_schedule.dart';
// import 'day_selector.dart';

class MeetingsSection extends StatelessWidget {
  final List<WeakName> weak;
  final List<MeetingData> todayMeeting;
  final List<User> allUsers;
  final int userID;
  const MeetingsSection(
      {super.key,
      required this.weak,
      required this.todayMeeting,
      required this.allUsers,
      required this.userID});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Meetings 🗓️",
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
                  RichText(
                      text: TextSpan(
                    text: 'You have ',
                    style: resource.font.copyWith(
                        fontSize: resource.dimension.mediumText,
                        color: Colors.grey.shade400,
                        fontWeight: FontWeight.bold),
                    children: [
                      TextSpan(
                        text: '${todayMeeting.length} meetings ',
                        style: resource.font.copyWith(
                            fontSize: resource.dimension.mediumText,
                            color: resource.color.primaryColor,
                            fontWeight: FontWeight.bold),
                      ),
                      TextSpan(
                        text: 'today',
                        style: resource.font.copyWith(
                            fontSize: resource.dimension.mediumText,
                            color: Colors.grey.shade400,
                            fontWeight: FontWeight.bold),
                      )
                    ],
                  ))
                ],
              ),
              GestureDetector(
                onTap: () {
                  context.goNamed(
                    'view-all-meetings',
                    extra: {'allUser': allUsers},
                    pathParameters: {'userId': userID.toString()},
                  );
                },
                child: Row(
                  children: [
                    Text(
                      "See All",
                      style: resource.font.copyWith(
                        fontSize: resource.dimension.smallText,
                        fontWeight: FontWeight.w600,
                        color: resource.color.primaryColor,
                        height: 1.0,
                      ),
                    ),
                    const SizedBox(
                      width: 3,
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 18,
                      color: resource.color.primaryColor,
                    )
                  ],
                ),
              )
            ],
          ),
        ),
        WeakBox(resource: resource, weak: weak)
      ],
    );
  }
}

class WeakBox extends StatelessWidget {
  const WeakBox({
    super.key,
    required this.resource,
    required this.weak,
  });

  final Resources resource;
  final List<WeakName> weak;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: SizedBox(
          height: 100,
          width: resource.screenWidth,
          child: CarouselView(
            onTap: null,
            itemSnapping: true,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            itemExtent: 80,
            shrinkExtent: 80,
            children: List.generate(
                weak.length,
                (index) => Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: weak[index].isSelected
                            ? resource.color.primaryColor
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      alignment: Alignment.center,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              DateFormat('E').format(weak[index].date),
                              style: resource.font.copyWith(
                                fontSize: resource.dimension.smallText,
                                fontWeight: FontWeight.w600,
                                color: weak[index].isSelected
                                    ? resource.color.secondaryColor
                                    : resource.color.backgroundColor,
                              ),
                            ),
                          ),
                          Text(
                            DateFormat('dd').format(weak[index].date),
                            style: resource.font.copyWith(
                              fontSize: resource.dimension.smallText,
                              fontWeight: FontWeight.w600,
                              color: weak[index].isSelected
                                  ? resource.color.secondaryColor
                                  : resource.color.backgroundColor,
                            ),
                          ),
                        ],
                      ),
                    )),
          )),
    );
  }
}

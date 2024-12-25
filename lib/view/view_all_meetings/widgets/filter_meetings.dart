import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/view_model/view_all_meetings_viewmodel.dart';

import '../../../bloc/view_all_meetings/view_all_meetings_bloc.dart';
import '../../../res/Resources.dart';

class FilterMeetings extends StatelessWidget {
  final ViewAllMeetingsViewmodel viewAllMeetingViewmodel;
  final String taskStatus;
  final int taskCount;
  const FilterMeetings(
      {super.key,
      required this.viewAllMeetingViewmodel,
      required this.taskStatus,
      required this.taskCount});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;

    return SizedBox(
      height: 40,
      child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: viewAllMeetingViewmodel.filterOptionsList.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final filterOption =
                viewAllMeetingViewmodel.filterOptionsList[index];
            return filterItem(
                viewAllMeetingsViewmodel: viewAllMeetingViewmodel,
                filterOption: filterOption,
                resource: resource,
                meetingsStatus: taskStatus,
                taskCount: taskCount,
                context: context);
          }),
    );
  }
}

Widget filterItem(
    {required final ViewAllMeetingsViewmodel viewAllMeetingsViewmodel,
    required final String filterOption,
    required final Resources resource,
    required final String meetingsStatus,
    required final int taskCount,
    required BuildContext context}) {
  return Padding(
    padding: const EdgeInsets.only(left: 8.0),
    child: GestureDetector(
      onTap: () {
        final viewAllMeetingBloc = context.read<ViewAllMeetingsBloc>();
        if (filterOption == 'Started Meetings') {
          viewAllMeetingsViewmodel.filterStartedMeetings(
              viewAllMeetingBloc, filterOption);
        } else {
          viewAllMeetingsViewmodel.filterUpcomingMeetings(
              viewAllMeetingBloc, filterOption);
        }
      },
      child: Chip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              filterOption,
              style: resource.font.copyWith(
                color: meetingsStatus == filterOption
                    ? resource.color.secondaryColor
                    : Colors.grey.shade400,
                fontSize: resource.dimension.smallText,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(
              width: 7,
            ),
            if (meetingsStatus == filterOption)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                decoration: BoxDecoration(
                    color: meetingsStatus == filterOption
                        ? resource.color.secondaryColor
                        : resource.color.backgroundColor,
                    borderRadius: BorderRadius.circular(45)),
                child: Text(
                  taskCount.toString(),
                  style: resource.font.copyWith(),
                ),
              )
          ],
        ),
        elevation: 4,
        shadowColor: Colors.black26,
        backgroundColor:
            meetingsStatus == filterOption ? Colors.black : Colors.grey.shade100,
        labelPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(45),
            side: const BorderSide(width: 1, color: Colors.transparent)),
      ),
    ),
  );
}

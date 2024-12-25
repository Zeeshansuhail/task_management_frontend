import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/res/Resources.dart';
import 'package:task_management_frontend/view_model/view_all_task_viewmodel.dart';

import '../../../bloc/view_all_task/view_all_task_bloc.dart';

class FilterOption extends StatelessWidget {
  final ViewAllTaskViewmodel viewAllTaskViewmodel;
  final String taskStatus;
  final int taskCount;
  const FilterOption(
      {super.key,
      required this.viewAllTaskViewmodel,
      required this.taskStatus,
      required this.taskCount});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return SizedBox(
      height: 40,
      child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: viewAllTaskViewmodel.filterOptionList.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final filterOption = viewAllTaskViewmodel.filterOptionList[index];
            return filterItem(
                viewAllTaskViewmodel: viewAllTaskViewmodel,
                filterOption: filterOption,
                resource: resource,
                taskStatus: taskStatus,
                taskCount: taskCount,
                context: context);
          }),
    );
  }
}

Widget filterItem(
    {required final ViewAllTaskViewmodel viewAllTaskViewmodel,
    required final String filterOption,
    required final Resources resource,
    required final String taskStatus,
    required final int taskCount,
    required BuildContext context}) {
  return Padding(
    padding: const EdgeInsets.only(left: 8.0),
    child: GestureDetector(
      onTap: () {
        final viewAllTaskBloc = context.read<ViewAllTaskBloc>();
        viewAllTaskViewmodel.filterTask(viewAllTaskBloc, filterOption);
      },
      child: Chip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              filterOption == 'All'
                  ? 'All tasks'
                  : filterOption == 'In Progress'
                      ? filterOption
                      : filterOption == 'Frozen'
                          ? filterOption
                          : 'Completed',
              style: resource.font.copyWith(
                color: taskStatus == filterOption
                    ? resource.color.secondaryColor
                    : Colors.grey.shade400,
                fontSize: resource.dimension.smallText,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(
              width: 7,
            ),
            if (taskStatus == filterOption)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                decoration: BoxDecoration(
                    color: taskStatus == filterOption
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
            taskStatus == filterOption ? Colors.black : Colors.grey.shade100,
        labelPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(45),
            side: const BorderSide(width: 1, color: Colors.transparent)),
      ),
    ),
  );
}

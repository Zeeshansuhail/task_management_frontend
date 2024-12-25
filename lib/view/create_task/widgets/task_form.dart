import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/bloc/create_task/create_task_bloc.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/view_model/create_task_viewmodel.dart';

import '../../../res/Resources.dart';
import '../../common/data_picker.dart';
import 'priority_selector.dart';

class TaskForm extends StatelessWidget {
  final CreateTaskViewModel viewModel;
  final bool isTaskAlert;
  const TaskForm(
      {super.key, required this.viewModel, required this.isTaskAlert});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;

    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16, top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Task Information 📝',
            style: resource.font.copyWith(
                fontSize: resource.dimension.bigText,
                fontWeight: FontWeight.bold,
                color: resource.color.backgroundColor,
                height: 1.0,
                letterSpacing: 1.0),
          ),
          const SizedBox(
            height: 16,
          ),
          _buildTextField(
              resource,
              'Task name',
              'Please enter task name',
              viewModel.taskNameController,
              viewModel.validateText(viewModel.taskNameController.text)),
          const SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: DatePicker(
                  errorText: viewModel.validateDate(
                      viewModel.startDateController.text.trim(),
                      fieldName: 'Start date'),
                  hintText: DateFormat('MMM dd, yyyy').format(DateTime.now()),
                  filedName: 'Start date',
                  controller: viewModel.startDateController,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DatePicker(
                  errorText: viewModel.validateDate(
                      viewModel.endDateController.text.trim(),
                      fieldName: 'End date'),
                  hintText: DateFormat('MMM dd, yyyy').format(DateTime.now()),
                  filedName: 'End date',
                  controller: viewModel.endDateController,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          _buildTextField(
              resource,
              'Task description',
              'Please enter task description',
              viewModel.taskDescriptionController,
              ''),

          const SizedBox(
            height: 10,
          ),
          _buildTextField(
              resource,
              'Task tags',
              'Category which the task related to',
              viewModel.taskTagsController,
              ''),
          const SizedBox(
            height: 8,
          ),
          const Divider(),
          const SizedBox(
            height: 8,
          ),
          _buildTextField(
              resource,
              'Task Related Stuff',
              'Eg. attachments or files',
              viewModel.taskRelatedStuffController,
              ''),
          const SizedBox(
            height: 10,
          ),
          // Row(
          //   children: [
          //     Expanded(
          //       child: TimePicker(
          //         label: 'Start Time',
          //         onTimeSelected: viewModel.setStartTime,
          //       ),
          //     ),
          //     const SizedBox(width: 10),
          //     Expanded(
          //       child: TimePicker(
          //         label: 'End Time',
          //         onTimeSelected: viewModel.setEndTime,
          //       ),
          //     ),
          //   ],
          // ),

          PrioritySelector(
            onPrioritySelected: (val) {},
            controller: viewModel.priorityController,
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            height: 55,
            alignment: Alignment.center,
            padding: const EdgeInsets.all(0),
            decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.circular(8)),
            child: SwitchListTile(
              title: Text("Give alter for this task",
                  style: resource.font.copyWith(fontWeight: FontWeight.bold)),
              value: isTaskAlert,
              activeTrackColor: resource.color.primaryColor,
              activeColor: resource.color.secondaryColor,
              onChanged: (value) {
                final createTaskBloc = context.read<CreateTaskBloc>();
                viewModel.toggleAlertTask(createTaskBloc, value);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(Resources resource, String filedName, String hintText,
      TextEditingController controller, String? errorText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              filedName,
              style: resource.font.copyWith(
                color: resource.color.backgroundColor,
                fontSize: resource.dimension.mediumText,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(
              width: 2,
            ),
            if (filedName == 'Task name')
              Text(
                '*',
                style: resource.font.copyWith(
                    color: resource.color.primaryColor,
                    fontSize: resource.dimension.bigText),
              )
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: resource.font.copyWith(
              color: Colors.grey,
              fontSize: resource.dimension.smallText,
              fontWeight: FontWeight.w600,
            ),
            errorText: filedName == 'Task name' ? errorText : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
          keyboardType: filedName == 'Task description'
              ? TextInputType.multiline
              : TextInputType.name,
          validator: (value) => filedName == 'Task name'
              ? viewModel.validateText(value ?? '', fieldName: filedName)
              : null,
          maxLines: filedName == 'Task description' ||
                  filedName == 'Task Related Stuff'
              ? 3
              : null,
        ),
      ],
    );
  }
}

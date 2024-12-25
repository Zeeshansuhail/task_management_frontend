import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/bloc/create_meeting/create_meeting_bloc.dart';
import 'package:task_management_frontend/model/data_model/user/user_model.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

import '../../../res/Resources.dart';
import '../../../view_model/create_meeting_viewmodel.dart';
import '../../common/data_picker.dart';
import '../../common/time_picker.dart';
import 'inviting_meeting.dart';

class MeetingForm extends StatelessWidget {
  final CreateMeetingViewModel viewModel;
  final bool isMeetingAlert;
  final List<User> allUser;
  final List<User> selectedUser;
  const MeetingForm(
      {super.key,
      required this.viewModel,
      required this.isMeetingAlert,
      required this.allUser,
      required this.selectedUser});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;

    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16, top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Meeting Information 📝',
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
              'Meeting name',
              'Please enter meeting name',
              viewModel.meetingNameController,
              viewModel.validateText(viewModel.meetingNameController.text)),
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
          Row(
            children: [
              Expanded(
                child: TimePicker(
                  errorText: viewModel.validateDate(
                      viewModel.meetingStartTimeController.text.trim(),
                      fieldName: 'Start time'),
                  hintText: DateFormat('hh:mm a').format(DateTime.now()),
                  filedName: 'Start time',
                  controller: viewModel.meetingStartTimeController,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TimePicker(
                  errorText: viewModel.validateDate(
                      viewModel.meetingEndTimeController.text.trim(),
                      fieldName: 'End time'),
                  hintText: DateFormat('hh:mm a').format(DateTime.now()),
                  filedName: 'End time',
                  controller: viewModel.meetingEndTimeController,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          _buildTextField(
              resource,
              'Meeting description',
              'Please enter meeting description',
              viewModel.meetingDescriptionController,
              ''),

          const SizedBox(
            height: 10,
          ),
          _buildTextField(
              resource,
              'Meeting links',
              'Paste your meeting links',
              viewModel.meetingUrlController,
              viewModel.validateText(viewModel.meetingUrlController.text)),
          const SizedBox(
            height: 10,
          ),
          SizedBox(
            child: InvitingMeetingMember(
                createMeetingViewModel: viewModel,
                allUsers: allUser,
                selectedAllUser: selectedUser),
          ),
          const SizedBox(
            height: 8,
          ),
          const Divider(),
          const SizedBox(
            height: 8,
          ),
          _buildTextField(
              resource,
              'Meeting Related Stuff',
              'Eg. attachments or files',
              viewModel.meetingRelatedStuffController,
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

          // PrioritySelector(
          //   onPrioritySelected: (val) {},
          //   controller: viewModel.priorityController,
          // ),
          // const SizedBox(
          //   height: 10,
          // ),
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
              value: isMeetingAlert,
              activeTrackColor: resource.color.primaryColor,
              activeColor: resource.color.secondaryColor,
              onChanged: (value) {
                final createMeetingBloc = context.read<CreateMeetingBloc>();
                viewModel.toggleAlertTask(createMeetingBloc, value);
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
            if ((filedName == 'Meeting name') || (filedName == 'Meeting links'))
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
            errorText:
                (filedName == 'Meeting name' || filedName == 'Meeting links')
                    ? errorText
                    : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
          keyboardType: filedName == 'Meeting description'
              ? TextInputType.multiline
              : TextInputType.name,
          validator: (value) => filedName == 'Meeting name'
              ? viewModel.validateText(value ?? '', fieldName: filedName)
              : null,
          maxLines: filedName == 'Meeting description' ||
                  filedName == 'Meeting Related Stuff'
              ? 3
              : null,
        ),
      ],
    );
  }
}

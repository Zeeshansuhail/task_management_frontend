import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

import '../../view_model/create_task_viewmodel.dart';

class DatePicker extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final String filedName;
  final String? errorText;
  final String? validate;

  const DatePicker({
    required this.hintText,
    this.errorText,
    super.key,
    required this.filedName,
    required this.controller,
    this.validate,
  });

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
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
          readOnly: true,
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.calendar_month),
            hintText: hintText,
            hintStyle: resource.font.copyWith(
              color: Colors.grey,
              fontSize: resource.dimension.smallText,
              fontWeight: FontWeight.w600,
            ),
            errorText: errorText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
          onTap: () async {
            DateTime? startDate = await showDatePicker(
                context: context,
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
                initialDate: DateTime.now(),
                currentDate: DateTime.now());
            controller.text =
                DateFormat('yyyy-MM-dd').format(startDate ?? DateTime.now());
          },
          keyboardType: TextInputType.name,
          validator: (value) => validate,
        ),
      ],
    );
  }
}

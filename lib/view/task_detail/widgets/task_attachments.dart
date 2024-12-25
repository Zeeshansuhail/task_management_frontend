import 'package:flutter/material.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

import '../../../res/Resources.dart';

class TaskAttachments extends StatelessWidget {
  final List<String> taskAttachment;
  const TaskAttachments({super.key, required this.taskAttachment});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Task Attachments 📌',
          style: resource.font.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: resource.dimension.defaultText),
        ),
        const SizedBox(
          height: 6,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 4, right: 4, top: 4),
          child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: taskAttachment.length,
            itemBuilder: (context, index) {
              final attachments = taskAttachment[index];
              return attachmentItem(attachent: attachments, resource: resource);
            },
          ),
        ),
      ],
    );
  }

  Widget attachmentItem(
      {required String attachent, required Resources resource}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      decoration: BoxDecoration(
          color: Colors.grey.shade200.withOpacity(0.8),
          borderRadius: BorderRadius.circular(8)),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(
            Icons.description,
            color: Colors.black54,
            size: 25,
          ),
          const SizedBox(
            width: 5,
          ),
          Text(
            attachent.toString(),
            style: resource.font.copyWith(
                color: resource.color.backgroundColor,
                fontWeight: FontWeight.w600,
                fontSize: resource.dimension.mediumText),
          )
        ],
      ),
    );
  }
}

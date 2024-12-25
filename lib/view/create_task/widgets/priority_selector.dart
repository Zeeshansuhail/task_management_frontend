import 'package:flutter/material.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/res/Resources.dart';

class PrioritySelector extends StatelessWidget {
  final void Function(String) onPrioritySelected;
  final TextEditingController controller;

  const PrioritySelector(
      {super.key, required this.onPrioritySelected, required this.controller});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Priority 📝',
          style: resource.font.copyWith(
            color: resource.color.backgroundColor,
            fontSize: resource.dimension.mediumText,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
                child: _buildPriorityButton(
                    'High', resource.color.primaryColor, resource)),
            Expanded(
                child: _buildPriorityButton(
                    'Medium', Colors.yellow.shade800, resource)),
            Expanded(
                child: _buildPriorityButton(
                    'Low', Colors.blue..shade800, resource)),
          ],
        ),
      ],
    );
  }

  Widget _buildPriorityButton(String label, Color color, Resources resource) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: ElevatedButton(
        onPressed: () => onPrioritySelected(label),
        style: ElevatedButton.styleFrom(
            backgroundColor: color,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: controller.text == label
                    ? BorderSide(
                        width: 1, color: resource.color.backgroundColor)
                    : BorderSide.none)),
        child: Text(
          label,
          style: resource.font.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

import '../../model/data_model/weak/weak_mode.dart';
import '../../res/Resources.dart';

class TodayTimes extends StatelessWidget {
  final List<WeakName> weak;
  final String date;

  const TodayTimes({super.key, required this.weak, required this.date});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          date,
          style: resource.font.copyWith(
              fontSize: resource.dimension.largerText,
              fontWeight: FontWeight.bold,
              color: resource.color.backgroundColor,
              height: 1.0,
              letterSpacing: 1.0),
        ),
        const SizedBox(
          height: 10,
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
      padding: const EdgeInsets.only(left: 0),
      child: SizedBox(
          height: 90,
          width: resource.screenWidth,
          child: CarouselView(
            onTap: null,
            itemSnapping: true,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            itemExtent: 80,
            shrinkExtent: 50,
            children: List.generate(
                weak.length,
                (index) => Container(
                      padding: const EdgeInsets.all(12),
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

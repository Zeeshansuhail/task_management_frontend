import 'package:flutter/material.dart';
import 'package:task_management_frontend/core/strings.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

class GreetingWidget extends StatelessWidget {
  const GreetingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Hello, Aya 👋",
                  style: resource.font.copyWith(
                      fontSize: resource.dimension.defaultText,
                      fontWeight: FontWeight.bold,
                      color: resource.color.whiteColor,
                      height: 1.0,
                      letterSpacing: 1.0),
                ),
                const SizedBox(
                  height: 8,
                ),
                Text("📣 3 Tasks are awaiting for you today",
                    style: resource.font.copyWith(
                      fontSize: resource.dimension.smallText,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    )),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {},
                child: Icon(
                  Icons.notifications_outlined,
                  color: resource.color.whiteColor,
                  size: resource.dimension.iconMediumSize,
                ),
              ),
              const SizedBox(
                width: 5,
              ),
              CircleAvatar(
                radius: 18,
                child: Image.asset(ImagesPath.userAvatar),
              )
            ],
          )
        ],
      ),
    );
  }
}

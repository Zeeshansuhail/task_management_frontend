import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/view_model/create_meeting_viewmodel.dart';

import '../../../bloc/create_meeting/create_meeting_bloc.dart';
import '../../../model/data_model/user/user_model.dart';
import '../../../res/Resources.dart';

class InvitingMeetingMember extends StatelessWidget {
  final CreateMeetingViewModel createMeetingViewModel;
  final List<User> allUsers;
  final List<User> selectedAllUser;
  const InvitingMeetingMember(
      {super.key,
      required this.createMeetingViewModel,
      required this.allUsers,
      required this.selectedAllUser});

  final int displayLimit = 3;

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    final hasAdditional = createMeetingViewModel.hasAddtional(
        displayLimit, selectedAllUser.length);
    final remainingCount = createMeetingViewModel.getRemainingImagesCount(
        displayLimit, selectedAllUser.length);

    return BlocListener<CreateMeetingBloc, CreateMeetingState>(
      listener: (context, state) {
        // if(state is InvitingMembersState)
      },
      child: BlocBuilder<CreateMeetingBloc, CreateMeetingState>(
        builder: (context, state) {
          final selectedUser = state.userData ?? <User>[];
          return Row(
            mainAxisAlignment: selectedUser.isNotEmpty
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 45,
                width: 160,
                child: assignMember(
                    hasAdditional,
                    displayLimit,
                    remainingCount,
                    selectedUser.length,
                    createMeetingViewModel.getRandomImages(
                        displayLimit, selectedUser.length),
                    resource),
              ),
              Expanded(
                child: SizedBox(
                  height: 45,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      await showDialog(
                          context: context,
                          builder: (context) {
                            return StatefulBuilder(
                                builder: (context, setState) {
                              return AlertDialog(
                                titlePadding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 12),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 12),
                                title: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Members ${state.userData?.length}',
                                      style: resource.font.copyWith(
                                          fontSize: resource.dimension.bigText,
                                          color: resource.color.backgroundColor,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    IconButton(
                                        onPressed: () {
                                          GoRouter.of(context).pop();
                                        },
                                        icon: Icon(
                                          Icons.cancel_outlined,
                                          size: 26,
                                          color: resource.color.backgroundColor,
                                        ))
                                  ],
                                ),
                                backgroundColor: resource.color.secondaryColor,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                content: Container(
                                    color: Colors.white,
                                    height: resource.screenHeight * 0.5,
                                    width: resource.screenWidth,
                                    child: Scrollbar(
                                      trackVisibility: true,
                                      thickness: 2,
                                      child: ListView.builder(
                                          itemCount: allUsers.length,
                                          itemBuilder: (context, index) {
                                            final user = allUsers[index];
                                            final image = createMeetingViewModel
                                                .getRandomImages(displayLimit,
                                                    allUsers.length);
                                            bool selectedMember = selectedUser
                                                .where((element) =>
                                                    element.id ==
                                                    allUsers[index].id)
                                                .toList()
                                                .isNotEmpty;

                                            return ListTile(
                                              leading: CircleAvatar(
                                                child: Image.asset(
                                                  image[index],
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                              title: Text(
                                                user.username,
                                                style: resource.font.copyWith(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              trailing: Checkbox(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(2),
                                                ),
                                                value: selectedMember,
                                                onChanged: (value) {
                                                  final createMeetingBloc =
                                                      context.read<
                                                          CreateMeetingBloc>();
                                                  createMeetingViewModel
                                                      .addInvitingMembers(
                                                          createMeetingBloc,
                                                          user);
                                                  selectedUser.add(user);
                                                  setState(() {});
                                                },
                                              ),
                                              subtitle: Text(
                                                user.role,
                                                style: resource.font.copyWith(
                                                  color: Colors.black45,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            );
                                          }),
                                    )),
                                actions: [
                                  SizedBox(
                                    width: resource.screenWidth * 0.45,
                                    height: 45,
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              resource.color.backgroundColor),
                                      child: Text(
                                        'Add members',
                                        style: resource.font.copyWith(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  )
                                ],
                              );
                            });
                          });
                    },
                    label: Text(
                      'Invite People ${state.userData?.length}',
                      style: resource.font.copyWith(
                        color: resource.color.secondaryColor,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(45)),
                      backgroundColor: resource.color.backgroundColor,
                    ),
                    icon: Icon(
                      Icons.add,
                      color: resource.color.secondaryColor,
                    ),
                  ),
                ),
              )
            ],
          );
        },
      ),
    );
  }

  Widget assignMember(bool hasAdditional, int displayLimit, int remainingCount,
      int membersLength, List<String> randomImages, Resources resource) {
    return Stack(
      clipBehavior: Clip.none,
      children: List.generate(
        hasAdditional ? displayLimit + 1 : membersLength,
        (index) {
          if (index < 3) {
            // Display the random image
            return Positioned(
              left: index * 22.0,
              child: CircleAvatar(
                radius: 16,
                child: Image.asset(
                  randomImages[index],
                  fit: BoxFit.cover,
                ),
              ),
            );
          } else if (index == displayLimit && hasAdditional) {
            return Positioned(
                left: index * 22.0,
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: resource.color.backgroundColor,
                  child: Text(
                    '+$remainingCount',
                    style: resource.font.copyWith(
                      color: resource.color.secondaryColor,
                      fontSize: resource.dimension.mediumText,
                    ),
                  ),
                ));
          } else {
            return Container();
          }
        },
      ),
    );
  }
}

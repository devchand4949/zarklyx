import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/core/constants/sources.dart';
import 'package:jarkly/core/utils/formatters.dart';
import 'package:jarkly/features/token/view/componants/show_token/counter_avtar.dart';
import 'package:jarkly/features/token/view/componants/show_token/token_timeline.dart';
import 'package:jarkly/features/token/viewmodels/show_token_controller.dart';

import '../model/token_model.dart';
import 'componants/new_token/attached_icon_button.dart';

class ShowToken extends GetView<ShowTokenController> {
  const ShowToken({super.key});


  @override
  Widget build(BuildContext context) {
    final tokenData = controller.tokenData.value?.data;
    return Scaffold(
      appBar: AppBar(leading: BackButton()),
      body: Obx(() {
        final response = controller.tokenData.value;

        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (response == null || response.data == null) {
          return const Center(child: Text("data not found"));
        }

        final tokenData = response.data;

        return SingleChildScrollView(
            child:Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 15),
                  leading: SizedBox(
                    height: 40,
                    width: 40,
                    child: Image.asset(AppSources.brandLogo, fit: BoxFit.contain),
                  ),
                  title: ResponsiveText(
                    tokenData.client.businessName,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.myDialogText,
                  ),
                  trailing: PopupMenuButton<int>(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12), //  BORDER RADIUS
                    ),
                    color: AppColors.myWhite,
                    icon: Icon(
                      Icons.more_vert,
                      size: 24,
                      color: AppColors.myDialogText,
                    ),
                    onSelected: (value) {
                      if (value == 1) {
                        controller.manageToken();
                      } else if (value == 2) {
                        controller.deleteToken();
                      }
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 1,
                        height: 30,
                        child: ResponsiveText(
                          "Manage Token",
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.myFontColor,
                        ),
                      ),
                      //  RED DIVIDER
                      PopupMenuItem<int>(
                        enabled: false, //
                        padding: EdgeInsets.zero,
                        height: 1,
                        child: Divider(
                          color: AppColors.myLightGrey,
                          thickness: 0.8,
                        ),
                      ),
                      PopupMenuItem(
                        value: 2,
                        height: 30,
                        child: ResponsiveText(
                          "Delete Token",
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.myFontColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(color: AppColors.myButtonBorderOutline, thickness: 0.9),

                ResponsivePadding(
                  horizontal: 25,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 15),

                      /// title and date..........................
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ResponsiveText(
                            tokenData.title,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.myDialogText,
                          ),
                          ResponsiveText(
                            AppFormatters.instance.formatDateToDec31(tokenData.assignments.first.createdAt.toString()),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.myDialogText,
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      ResponsiveText(
                        tokenData.description,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.myFontColor,
                        maxLines: 5,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 15),

                      /// doc show gallery........................
                      if(controller.tokenData.value != null && controller.tokenData.value!.data.attachments.isNotEmpty)
                        AttachedIconButton(onTap: () => controller.showGallery()),
                        const SizedBox(height: 30),

                      /// reporter.................................
                      ResponsiveText(
                        "Reporter",
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.myDialogText,
                      ),
                      if(tokenData.assignments.isNotEmpty)
                        ListTile(
                        leading: CounterAvtar(text: tokenData.assignments.first.assignedByUser.firstName[0].toUpperCase()),
                        title: ResponsiveText(
                          "${tokenData.assignments.first.assignedByUser.firstName} ${tokenData.assignments.first.assignedByUser.lastName}",
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.myFontColor,
                        ),
                      ),
                      const SizedBox(height: 20),

                      /// assignees and priority...................
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ResponsiveText(
                            "Assignees",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.myDialogText,
                          ),
                          ResponsiveText(
                            "Priority",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.myPriority,
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          StackAvatar(assignments: tokenData.assignments),
                          Wrap(
                            children: [
                              Icon(CupertinoIcons.up_arrow, size: 20, color: AppColors.myYellow),
                              ResponsiveText(
                                tokenData.priority,
                                fontSize: 12,
                                color: AppColors.myYellow,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      /// deadlines...............................
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ResponsiveText(
                            "Deadline",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.myDialogText,
                          ),
                          Obx(
                                () => Container(
                              height: 30,
                              padding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: AppColors.reporterChip,
                              ),
                              child: PopupMenuButton<String>(
                                color: AppColors.myWhite,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(8)),
                                padding: EdgeInsets.zero,
                                constraints: BoxConstraints(
                                  minWidth: 120, //  button width ke equal set karo
                                ),
                                onSelected: controller.selectedStatus,
                                itemBuilder: (context) => controller.statusList
                                    .map(
                                      (status) => PopupMenuItem<String>(
                                    value: status,
                                    child: SizedBox(
                                      width: 120, //  SAME width
                                      child: ResponsiveText(
                                        status,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                )
                                    .toList(),
                                child: Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.arrow_drop_down,
                                      color: AppColors.myPurple,
                                    ),
                                    ResponsiveText(
                                      "In ${controller.selectedStatus.value}",
                                      // tokenData.overallStatus,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.myPurple,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      ResponsiveText(
                        AppFormatters.instance.formatDateToMMMDDYYYY(tokenData.expectedDate.toString()),
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.myFontColor,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Divider(color: AppColors.myButtonBorderOutline, thickness: 0.9),

                const SizedBox(height: 25),
                ResponsivePadding(
                  horizontal: 25,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 15),

                      /// token timeline ...............................
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ResponsiveText(
                                "Token Timeline",
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.myDialogText,
                              ),
                              ResponsiveText(
                                "Total: 1d 3h 37m",
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.myFontColor,
                              ),
                            ],
                          ),
                        ],
                      ),
                      Divider(
                        color: AppColors.myButtonBorderOutline,
                        thickness: 0.9,
                      ),

                      ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: tokenData.timelines.length,
                        itemBuilder: (context, index) {
                          final timeline = tokenData.timelines[index];
                          final status = timeline.newValue ?? '';

                          return TokenTimeLine(
                            title: status,
                            countTime: "(1h 34m 9s)",
                            icon: getTimelineIcon(status),
                            bgColor: getTimelineBg(status),
                            iconColor: getTimelineIconColor(status),
                            subTitle: AppFormatters.instance.formatDateToMMDDYYWithTime(timeline.createdAt.toString()),
                          );
                        },
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            )
        );
      }),
    );
  }
}


IconData getTimelineIcon(String status) {
  switch (status.toLowerCase()) {
    case 'completed':
      return Icons.check_circle;
    case 'pending':
      return Icons.hourglass_empty;
    case 'processing':
      return Icons.autorenew;
    case 'changes':
      return Icons.edit;
    default:
      return Icons.rate_review;
  }
}

Color getTimelineBg(String status) {
  switch (status.toLowerCase()) {
    case 'completed':
      return AppColors.myCompleteLight;
    case 'pending':
      return AppColors.myPendingLight;
    case 'processing':
      return AppColors.myProcessingLight;
    case 'changes':
      return AppColors.myChangesLight;
    default:
      return AppColors.myReviewLight;
  }
}

Color getTimelineIconColor(String status) {
  switch (status.toLowerCase()) {
    case 'completed':
      return AppColors.myCompleteDark;
    case 'pending':
      return AppColors.myPendingDark;
    case 'processing':
      return AppColors.myProcessingDark;
    case 'changes':
      return AppColors.myChangesDark;
    default:
      return AppColors.myReviewDark;
  }
}

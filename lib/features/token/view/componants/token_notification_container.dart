import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jarkly/core/common_widgets/my_responsive.dart';
import 'package:jarkly/core/constants/app_color.dart';
import 'package:jarkly/core/utils/formatters.dart';
import 'package:jarkly/features/token/model/token_model.dart';

class TokenNotificationContainer extends StatelessWidget {
  final bool isShow;
  final VoidCallback onTap;
  final TokenListModel tokenListModel;
  const TokenNotificationContainer({super.key, required this.isShow, required this.onTap, required this.tokenListModel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 25,vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.myTokenNotDown,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: isShow ? AppColors.myTokenNotUpper : AppColors.myTealCyanLight,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ResponsiveText(
                        tokenListModel.client.businessName,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.myFontColor,
                      ),
                      Spacer(),
                      ResponsiveText(
                        '${AppFormatters.instance.formatDateToDec31(tokenListModel.displayDate.toString())}',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: isShow ? AppColors.myFontColor : AppColors.myTealCyan
                      ),
                      ResponsiveSizedBox(width: 5),
                      !isShow ? Icon(Icons.circle, size: 8, color: isShow ? AppColors.myIconColor : AppColors.myTealCyan) : SizedBox(),
                    ],
                  ),
                  ResponsiveSizedBox(height: 7),
                  ResponsiveText(
                    tokenListModel.title,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ),
            ResponsivePadding(
              vertical: 10,
              horizontal: 30,
              child: Row(
                children: [
                  Wrap(
                    children: [
                      Icon(
                        CupertinoIcons.up_arrow,
                        size: 20,
                        color: AppColors.myYellow,
                      ),
                      ResponsiveText(
                        tokenListModel.priority,
                        fontSize: 13,
                        color: AppColors.myYellow,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  Spacer(),
                  ResponsiveText(
                    tokenListModel.overallStatus,
                    fontSize: 13,
                    color: AppColors.myBlue,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:soor_user_app/core/const/assets.dart';
import 'package:soor_user_app/core/const/colors.dart';
import 'package:soor_user_app/core/extensions/main_app.dart';
import 'package:soor_user_app/core/extensions/strings.dart';
import 'package:soor_user_app/core/functions/dates.dart';
import 'package:soor_user_app/core/themes/app_boxes_decoration.dart';
import 'package:soor_user_app/core/themes/app_text_styles.dart';
import 'package:soor_user_app/core/widgets/custom_app_bar.dart';
import 'package:soor_user_app/features/connections_methods/data/models/notification_model.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "notifications",
        actionIcon: Icon(
          Icons.close,
          color: Theme.of(context).colorScheme.onPrimary,
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
        shrinkWrap: true,
        reverse: true,
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
            decoration: AppBoxDecoration.filledContainer(
              AppColors.appBarColor,
              12.r,
            ),
            child: Row(
              spacing: 8.w,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 20.r,
                  child: SvgPicture.asset(AppAssets.iconLogo, width: 20.w),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notifications[index].title.firstCharacterUpper,
                      style: AppTextStyles.textFtS14FW500,
                    ),
                    Text(
                      notifications[index].message.firstCharacterUpper,
                      style: AppTextStyles.textFtS12FW500,
                    ),
                  ],
                ),
                Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppDates.dayState(
                        notifications[index].dateTime
                      ),
                      style: AppTextStyles.textFtS12FW500,
                    ),
                    Text(
                      AppDates.customTimeForm(
                        AppDates.dateAndTime(
                          DateTime.now(),
                          notifications[index].timeOfDay,
                        ),
                      ),
                      style: AppTextStyles.textFtS12FW500,
                    ),
                  ],
                ).sized(horizontal: 80.w),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(height: 8.h);
        },
        itemCount: notifications.length,
      ),
    );
  }
}

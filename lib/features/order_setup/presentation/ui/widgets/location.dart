import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/routes/routes.dart';

import '../../../../../core/const/colors.dart';
import '../../../../../core/extensions/strings.dart';
import '../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../core/themes/app_text_styles.dart';

class Location extends StatelessWidget {
  const Location({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: AppBoxDecoration.filledContainer(AppColors.appBarColor, 22.r),
          height: 150.h,
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
          clipBehavior: Clip.antiAliasWithSaveLayer,
          child: Image.network(
            fit: BoxFit.cover,
            "https://i.pinimg.com/736x/ca/55/2b/ca552bb5aace38f05c4329516680e205.jpg",
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "riyadh, saudi arabia".capitalizeEveryWord,
              style: AppTextStyles.textFtS14FW500,
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.locationDeterminator);
              },
              child: Row(
                spacing: 1.w,
                children: [
                  Icon(Icons.edit),
                  Text(
                    "update".capitalizeEveryWord,
                    style: AppTextStyles.textFtS14FW600,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

import 'package:easy_stars/easy_stars.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:soor_user_app/core/const/assets.dart';
import 'package:soor_user_app/core/extensions/aligns.dart';
import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/extensions/paddings.dart';
import '../../../../../../../core/extensions/strings.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../../core/themes/app_text_styles.dart';
import '../../../../../../../core/widgets/custom_button.dart';

class RatingSuccess extends StatelessWidget {
  const RatingSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "rating".firstCharacterUpper,
              style: AppTextStyles.textFtS16FW600,
            ),
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.close),
            ),
          ],
        ).symmetricPadding(vertical: 16.h, horizontal: 16.w),
        Container(
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
          decoration: AppBoxDecoration.filledContainer(Colors.black, 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 12.h,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 50.w, vertical: 50.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.mainColor.withAlpha(400),
                      AppColors.mainColor.withAlpha(200),
                    ],
                  ),
                ),
                child: SvgPicture.asset(AppAssets.emoji),
              ),
              Text(
                "your rating has been submitted successfully."
                    .firstCharacterUpper,
              ),
              CustomButton(
                onTap: () {
                  Navigator.pop(context);
                },
                decoration: AppBoxDecoration.filledContainer(
                  AppColors.mainColor,
                  12.h,
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                label: "close",
              ),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/routes/routes.dart';
import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/extensions/strings.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../../core/themes/app_text_styles.dart';
import '../../../../../../../core/widgets/custom_button.dart';

class LocationInfoContainer extends StatelessWidget {
  const LocationInfoContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppBoxDecoration.filledContainer(AppColors.appBarColor, 0),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12.h,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4.h,
            children: [
              Text(
                "riyadh, saudi arabia".capitalizeEveryWord,
                style: AppTextStyles.textFtS14FW600,
              ),
              Text(
                "coordinates of the address on the globe"
                    .firstCharacterUpper,
                style: AppTextStyles.textFtS12FW500.copyWith(
                  color: AppColors.gray400,
                ),
              ),
            ],
          ),
          CustomButton(
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.locationConfirm);
            },
            padding: EdgeInsets.symmetric(vertical: 10.h),
            decoration: AppBoxDecoration.filledContainer(
              AppColors.mainColor,
              8.r,
            ),
            label: "save",
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/extensions/strings.dart';
import '../../../../../../../core/routes/routes.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../../core/widgets/custom_button.dart';

class OrderNavigateActions extends StatelessWidget {
  const OrderNavigateActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16.w,
      children: [
        Expanded(
          child: CustomButton(
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.orderTracking);
            },
            padding: EdgeInsets.symmetric(vertical: 8.h),
            decoration: AppBoxDecoration.filledContainer(AppColors.mainColor, 8.r),
            textColor: Colors.white,
            label: "order tracking".firstCharacterUpper,
          ),
        ),
        Expanded(
          child: CustomButton(
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.layout);
            },
            padding: EdgeInsets.symmetric(vertical: 8.h),
            decoration: AppBoxDecoration.filledContainer(
              Colors.transparent,
              8.r,
            ).copyWith(border: Border.all(color: AppColors.mainColor)),
            textColor: AppColors.mainColor,
            label: "home screen".firstCharacterUpper,
          ),
        ),
      ],
    );
  }
}

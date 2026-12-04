import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/routes/routes.dart';
import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/extensions/aligns.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../../core/widgets/custom_button.dart';
import '../../../../../../auth/presentation/ui/pages/register_screen/widgets/policy_check_box.dart';

class CustomBottomSheet extends StatelessWidget {
  const CustomBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Spacer(),
        Container(
          decoration: AppBoxDecoration.filledContainer(
            AppColors.greyDark,
            8.r,
          ).copyWith(gradient: AppColors.greyGradientColor),
          padding: EdgeInsetsGeometry.symmetric(horizontal: 8.w, vertical: 8.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12.h,
            children: [
              PolicyCheckBox(),
              CustomButton(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.orderSuccess,);
                },
                decoration: AppBoxDecoration.filledContainer(AppColors.mainColor, 12.r),
                label: "payment",
                padding: EdgeInsets.symmetric(vertical: 10.h),
              ),
            ],
          ),
        ).bottomAligning,
      ],
    );
  }
}

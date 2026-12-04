import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../../core/const/colors.dart';
import '../../../../../../../../core/extensions/strings.dart';
import '../../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../../../core/themes/app_text_styles.dart';
import 'payment_methods_radios.dart';

class PaymentMethods extends StatelessWidget {
  const PaymentMethods({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppBoxDecoration.filledContainer(
        AppColors.greyDark,
        8.r,
      ).copyWith(gradient: AppColors.greyGradientColor),
      padding: EdgeInsetsGeometry.symmetric(horizontal: 8.w, vertical: 8.h),
      child: Column(
        spacing: 12.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "payment methods".firstCharacterUpper,
            style: AppTextStyles.textFtS16FW400,
          ),
          PaymentMethodsRadios(),
        ],
      ),
    );
  }
}

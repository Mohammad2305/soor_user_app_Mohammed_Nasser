import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/extensions/strings.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../../core/themes/app_text_styles.dart';
import '../../../../../data/models/payment_method_model.dart';

class SelectedPaymentMethod extends StatelessWidget {
  const SelectedPaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppBoxDecoration.filledContainer(
        AppColors.greyDark,
        8.r,
      ).copyWith(gradient: AppColors.greyGradientColor),
      padding: EdgeInsetsGeometry.symmetric(horizontal: 8.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "payment methods".firstCharacterUpper,
            style: AppTextStyles.textFtS16FW600,
          ),
          SvgPicture.asset(paymentMethods[0].icon),
        ],
      ),
    );
  }
}

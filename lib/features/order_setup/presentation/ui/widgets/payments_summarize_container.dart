import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../core/const/colors.dart';
import '../../../../../core/extensions/strings.dart';
import '../../../../../core/themes/app_text_styles.dart';
import '../pages/details_revision/widgets/payments_summarize/payments_summarize_formula.dart';

class PaymentsSummarizeContainer extends StatelessWidget {
  const PaymentsSummarizeContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppBoxDecoration.filledContainer(
        AppColors.greyDark,
        8.r,
      ).copyWith(gradient: AppColors.greyGradientColor),
      padding: EdgeInsetsGeometry.symmetric(horizontal: 8.w, vertical: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12.h,
        children: [
          Text(
            "payment methods".firstCharacterUpper,
            style: AppTextStyles.textFtS16FW400,
          ),
          PaymentsSummarizeFormula(
            title: "order price",
            description: "1500 riyal".capitalizeEveryWord,
          ),
          PaymentsSummarizeFormula(
            title: "delivery price",
            description: "50 riyal".capitalizeEveryWord,
          ),
          PaymentsSummarizeFormula(
            title: "total price",
            description: "1550 riyal".capitalizeEveryWord,
            textColor: AppColors.mainColor,
          ),
        ],
      ),
    );
  }
}

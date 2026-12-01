import 'package:flutter/material.dart';
import 'package:soor_user_app/core/extensions/strings.dart';
import '../../../../../../../../core/themes/app_text_styles.dart';

class PaymentsSummarizeFormula extends StatelessWidget {
  final String title;
  final String description;
  final Color? textColor;

  const PaymentsSummarizeFormula({
    super.key,
    required this.title,
    required this.description,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title.firstCharacterUpper,
          style: AppTextStyles.textFtS14FW500.copyWith(color: textColor),
        ),
        Text(
          description.firstCharacterUpper,
          style: AppTextStyles.textFtS14FW500.copyWith(color: textColor),
        ),
      ],
    );
  }
}

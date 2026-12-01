import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../../core/const/colors.dart';
import '../../../../../../../../core/extensions/strings.dart';
import '../../../../../../../../core/themes/app_text_styles.dart';

class BookingDetailsFormula extends StatelessWidget {
  final String title;
  final String description;
  const BookingDetailsFormula({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8.h,
        children: [
          Text(
            title.firstCharacterUpper,
            style: AppTextStyles.textFtS14FW500.copyWith(
              color: AppColors.greyDark,
            ),
          ),
          Text(
            description.firstCharacterUpper,
            style: AppTextStyles.textFtS14FW500,
          ),
        ],
      ),
    );
  }
}

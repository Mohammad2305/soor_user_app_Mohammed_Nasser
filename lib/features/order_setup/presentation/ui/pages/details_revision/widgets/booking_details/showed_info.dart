import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../../core/const/colors.dart';
import '../../../../../../../../core/extensions/strings.dart';
import '../../../../../../../../core/themes/app_text_styles.dart';
import 'booking_details_formula.dart';

class ShowedInfo extends StatelessWidget {
  const ShowedInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8.h,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "booking details".firstCharacterUpper,
              style: AppTextStyles.textFtS16FW400,
            ),
            Text(
              "1550 riyals".capitalizeEveryWord,
              style: AppTextStyles.textFtS16FW600.copyWith(
                color: AppColors.mainColor,
              ),
            ),
          ],
        ),
        Row(
          children: [
            BookingDetailsFormula(
              title: "start time and date",
              description: "26/10/2022  3:00 pm",
            ),
            BookingDetailsFormula(
              title: "guards number",
              description: "3 guards",
            ),
          ],
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../../../core/const/colors.dart';
import '../../../../../../../../../core/extensions/strings.dart';
import '../../../../../../../../../core/themes/app_text_styles.dart';

class CountDetermination extends StatelessWidget {
  final int count;
  final void Function()? minusPress;
  final void Function()? addPress;
  final String label;

  const CountDetermination({
    super.key,
    required this.count,
    this.minusPress,
    this.addPress,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12.h,
      children: [
        Text(
          label.firstCharacterUpper,
          style: AppTextStyles.textFtS14FW500,
        ),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.avatarColor),
            borderRadius: BorderRadius.circular(12.r),
          ),
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(onPressed: minusPress, icon: Icon(Icons.minimize)),
              Text(count.toString(), style: AppTextStyles.textFtS14FW500),
              IconButton(onPressed: addPress, icon: Icon(Icons.add)),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:soor_user_app/core/extensions/strings.dart';
import 'package:soor_user_app/core/themes/app_text_styles.dart';
import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/extensions/paddings.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';

class SettingItem extends StatelessWidget {
  final String icon;
  final String label;
  final Widget? child;
  final void Function()? onTap;
  const SettingItem({super.key, required this.icon, required this.label, this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: AppBoxDecoration.filledContainer(AppColors.appBarColor, 12.r),
        height: 56.h,
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 18.w),
        child: Row(
          spacing: 8.w,
          children: [
            SvgPicture.asset(icon),
            Text(
              label.firstCharacterUpper,
              style: AppTextStyles.textFtS14FW500,
            ),
            Spacer(),
            child??Icon(Icons.arrow_forward_ios),
          ],
        ),
      ),
    ).symmetricPadding(horizontal: 15.w);
  }
}

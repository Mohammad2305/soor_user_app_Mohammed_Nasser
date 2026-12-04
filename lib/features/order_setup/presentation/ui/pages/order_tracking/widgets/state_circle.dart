import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/const/main_const.dart';

import '../../../../../../../core/const/colors.dart';

class StateCircle extends StatelessWidget {
  final String state;
  final Widget? child;

  const StateCircle({super.key, this.child, required this.state});

  @override
  Widget build(BuildContext context) {
    late Color? middle;
    late Color? lower;

    if (state == MainAppConst.not) {
      middle = AppColors.hiddenSapphire;
      lower = AppColors.primary;
    } else if (state == MainAppConst.processing) {
      middle = AppColors.primary;
      lower = AppColors.gray400;
    } else if (state == MainAppConst.finished) {
      middle = AppColors.hiddenSapphire;
      lower = AppColors.hiddenSapphire;
    } else {
      middle = Colors.white;
      lower = Colors.white;
    }

    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.hiddenSapphire,
      ),
      padding: state == MainAppConst.finished
          ? EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h)
          : EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
      child: Container(
        decoration: BoxDecoration(shape: BoxShape.circle, color: middle),
        padding: state == MainAppConst.finished
            ? EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h)
            : EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
        child: Container(
          decoration: BoxDecoration(shape: BoxShape.circle, color: lower),
          padding: state == MainAppConst.finished
              ? EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h)
              : EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
          child: state == MainAppConst.finished ? child : SizedBox.shrink(),
        ),
      ),
    );
  }
}

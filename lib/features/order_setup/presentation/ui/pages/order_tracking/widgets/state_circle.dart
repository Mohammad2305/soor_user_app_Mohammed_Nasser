import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/const/colors.dart';

class StateCircle extends StatelessWidget {
  final Color upperCircleColor;
  final Color middleCircleColor;
  final Color lowerCircleColor;
  final Widget? child;

  const StateCircle({
    super.key,
    required this.upperCircleColor,
    required this.middleCircleColor,
    required this.lowerCircleColor,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: lowerCircleColor,
      ),
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: middleCircleColor,
        ),
        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: upperCircleColor,
          ),
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
          child: child,
        ),
      ),
    );
  }
}

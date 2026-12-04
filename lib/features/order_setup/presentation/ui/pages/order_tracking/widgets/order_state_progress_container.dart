import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/const/main_const.dart';
import 'package:soor_user_app/core/extensions/main_app.dart';
import 'package:soor_user_app/core/extensions/strings.dart';
import 'package:soor_user_app/core/themes/app_text_styles.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/state_circle.dart';

import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../data/models/progress_step_model.dart';

class OrderStateProgressContainer extends StatefulWidget {
  const OrderStateProgressContainer({super.key});

  @override
  State<OrderStateProgressContainer> createState() =>
      _OrderStateProgressContainerState();
}

class _OrderStateProgressContainerState
    extends State<OrderStateProgressContainer> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppBoxDecoration.filledContainer(
        AppColors.greyDark,
        8.r,
      ).copyWith(gradient: AppColors.greyGradientColor),
      padding: EdgeInsetsGeometry.symmetric(horizontal: 8.w, vertical: 8.h),
      child: ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Row(
            spacing: 10.w,
            children: [
              StateCircle(state: items[index].state, child: Icon(Icons.check)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    items[index].title.firstCharacterUpper,
                    style: AppTextStyles.textFtS14FW600.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  Text(
                    "here the description is writing".firstCharacterUpper,
                    style: AppTextStyles.textFtS14FW500,
                  ),
                ],
              ),
            ],
          );
        },
        separatorBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(left: 12.w),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: AppColors.primary, width: 5.w),
              ),
            ),
            height: 30.h,
          );
        },
        itemCount: items.length,
      ),
    );
  }
}

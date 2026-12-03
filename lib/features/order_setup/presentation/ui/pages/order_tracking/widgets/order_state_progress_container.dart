import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/extensions/strings.dart';
import 'package:soor_user_app/core/themes/app_text_styles.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/state_circle.dart';

import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';

class OrderStateProgressContainer extends StatefulWidget {
  const OrderStateProgressContainer({super.key});

  @override
  State<OrderStateProgressContainer> createState() =>
      _OrderStateProgressContainerState();
}

class _OrderStateProgressContainerState
    extends State<OrderStateProgressContainer> {
  int selectedIndex = 0;
  List<String> items = ["guards accept", "guards arrived", "guards finish",];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppBoxDecoration.general(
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
              StateCircle(
                lowerCircleColor: AppColors.hiddenSapphire,
                middleCircleColor: AppColors.primary,
                upperCircleColor: Colors.white,
                child: Icon(Icons.check, size: 10.sp,),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(items[index].firstCharacterUpper, style: AppTextStyles.textFtS14FW600.copyWith(color: AppColors.primary)),
                  Text("here the description is writing".firstCharacterUpper, style: AppTextStyles.textFtS14FW500),
                ],
              ),
            ],
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(height: 10.h);
        },
        itemCount: items.length,
      ),
    );
  }
}

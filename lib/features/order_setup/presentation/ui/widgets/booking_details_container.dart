import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/models/orders_model.dart';
import 'package:soor_user_app/core/themes/app_text_styles.dart';
import '../../../../../core/const/colors.dart';
import '../../../../../core/extensions/strings.dart';
import '../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../pages/details_revision/widgets/booking_details/hidden_info.dart';
import '../pages/details_revision/widgets/booking_details/showed_info.dart';

class BookingDetailsContainer extends StatefulWidget {
  final bool isBooked;

  const BookingDetailsContainer({super.key, required this.isBooked});

  @override
  State<BookingDetailsContainer> createState() =>
      _BookingDetailsContainerState();
}

class _BookingDetailsContainerState extends State<BookingDetailsContainer> {
  bool isShowed = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppBoxDecoration.filledContainer(
        AppColors.greyDark,
        8.r,
      ).copyWith(gradient: AppColors.greyGradientColor),
      padding: EdgeInsetsGeometry.symmetric(horizontal: 8.w, vertical: 8.h),
      child: Column(
        spacing: 8.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShowedInfo(),
          HiddenInfo(isAppear: isShowed),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomButton(
                width: 86.w,
                decoration: AppBoxDecoration.filledContainer(Colors.transparent, 0),
                label: "more".firstCharacterUpper,
                icon: Icon(
                  !isShowed
                      ? Icons.keyboard_arrow_down_outlined
                      : Icons.keyboard_arrow_up_outlined,
                ),
                onTap: () {
                  setState(() {
                    isShowed = !isShowed;
                  });
                },
              ),
              widget.isBooked
                  ? Container(
                      decoration: AppBoxDecoration.filledContainer(
                        orders[2].color!,
                        12.r,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 2.h,
                      ),
                      child: Text(
                        orders[2].orderState.firstCharacterUpper,
                        style: AppTextStyles.textFtS14FW500,
                      ),
                    )
                  : SizedBox.shrink(),
            ],
          ),
        ],
      ),
    );
  }
}

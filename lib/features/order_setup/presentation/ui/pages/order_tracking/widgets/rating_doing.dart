import 'package:easy_stars/easy_stars.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/rating_success.dart';
import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/extensions/paddings.dart';
import '../../../../../../../core/extensions/strings.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../../core/themes/app_text_styles.dart';
import '../../../../../../../core/widgets/custom_button.dart';
import '../../../../manager/order_details_cubit.dart';

class RatingDoing extends StatelessWidget {
  const RatingDoing({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> ratingItems = [
      "general appearance",
      "punctuality",
      "manner of interaction",
      "safety and trust",
      "overall satisfaction",
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "rating".firstCharacterUpper,
              style: AppTextStyles.textFtS16FW600,
            ),
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.close),
            ),
          ],
        ).symmetricPadding(vertical: 16.h, horizontal: 16.w),
        Container(
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
          decoration: AppBoxDecoration.filledContainer(Colors.black, 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 12.h,
            children: [
              BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
                builder: (context, state) {
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            ratingItems[index].firstCharacterUpper,
                            style: AppTextStyles.textFtS14FW500,
                          ),
                          EasyStarsRating(
                            initialRating: 0,
                            spacing: 2.w,
                            starSize: 20.sp,
                            filledColor: AppColors.mainColor,
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 12.h);
                    },
                    itemCount: ratingItems.length,
                  );
                },
              ),
              CustomButton(
                onTap: () {
                  Navigator.pop(context);
                  showBottomSheet(
                    context: context,
                    builder: (context) {
                      return RatingSuccess();
                    },
                  );
                },
                decoration: AppBoxDecoration.filledContainer(
                  AppColors.mainColor,
                  12.h,
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                label: "send",
              ),
            ],
          ),
        ),
      ],
    );
  }
}

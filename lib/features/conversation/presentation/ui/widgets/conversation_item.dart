import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/const/assets.dart';
import '../../../../../core/const/colors.dart';
import '../../../../../core/extensions/strings.dart';
import '../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../core/themes/app_text_styles.dart';
import '../../../../layout/presentation/ui/layouts/home/widgets/gradient_circle.dart';

class ConversationItem extends StatelessWidget {
  final int? count;

  const ConversationItem({super.key, this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppBoxDecoration.filledContainer(AppColors.appBarColor, 12.r),
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 18.w),
      child: Row(
        spacing: 8.w,
        children: [
          GradientCircle(
            svgImage: AppAssets.iconLogo,
            gradientColors: [AppColors.avatarColor, AppColors.avatarColor],
            diameter: 40,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      spacing: 4.w,
                      children: [
                        Text(
                          "Soor".capitalizeEveryWord,
                          style: AppTextStyles.textFtS14FW500.copyWith(
                            color: AppColors.mainColor,
                          ),
                        ),
                        (count ?? 0) > 0
                            ? CircleAvatar(
                                radius: 10.sp,
                                backgroundColor: Colors.red,
                                child: Text(count.toString()),
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
                    Text(
                      "13.47".capitalizeEveryWord,
                      style: AppTextStyles.textFtS14FW500,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "excellent service".firstCharacterUpper,
                      style: AppTextStyles.textFtS14FW500.copyWith(
                        color: AppColors.greyDark,
                      ),
                    ),
                    SvgPicture.asset(AppAssets.doubleCheck),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

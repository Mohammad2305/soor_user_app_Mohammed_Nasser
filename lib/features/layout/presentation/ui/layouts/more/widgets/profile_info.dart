import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/const/assets.dart';
import 'package:soor_user_app/core/extensions/strings.dart';
import 'package:soor_user_app/core/routes/routes.dart';
import 'package:soor_user_app/core/themes/app_text_styles.dart';
import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/extensions/paddings.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../home/widgets/gradient_circle.dart';

class ProfileInfo extends StatelessWidget {
  const ProfileInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppBoxDecoration.filledContainer(AppColors.hiddenSapphire, 12.r),
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 18.w),
      child: Row(
        spacing: 8.w,
        children: [
          GradientCircle(
            svgImage: AppAssets.single,
            gradientColors: [?Colors.blueGrey[700], ?Colors.blueGrey[700]],
            diameter: 40,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "user name".capitalizeEveryWord,
                style: AppTextStyles.textFtS14FW500,
              ),
              Text(
                "+9054545656",
                style: AppTextStyles.textFtS14FW500.copyWith(
                  color: AppColors.greyDark,
                ),
              ),
            ],
          ),
          Spacer(),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.profile);
            },
            icon: Icon(Icons.edit),
          ),
        ],
      ),
    ).symmetricPadding(horizontal: 15.w);
  }
}

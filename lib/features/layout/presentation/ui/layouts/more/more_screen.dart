import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/const/assets.dart';
import 'package:soor_user_app/core/const/colors.dart';
import 'package:soor_user_app/core/routes/routes.dart';
import 'package:soor_user_app/core/themes/app_text_styles.dart';
import 'package:soor_user_app/features/layout/presentation/ui/layouts/more/widgets/profile_info.dart';
import 'package:soor_user_app/features/layout/presentation/ui/layouts/more/widgets/setting_item.dart';
import 'package:soor_user_app/features/layout/presentation/ui/widgets/custom_app_bar.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16.h,
      children: [
        CustomAppBar(appBarLabel: "more"),
        ProfileInfo(),
        SettingItem(
          icon: AppAssets.global,
          label: 'language change',
          child: Row(
            spacing: 8.w,
            children: [
              Text(
                "English",
                style: AppTextStyles.textFtS14FW500.copyWith(
                  color: AppColors.mainColor,
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: AppColors.mainColor),
            ],
          ),
        ),
        SettingItem(
          icon: AppAssets.sms,
          label: 'conversations',
          onTap: () {
            Navigator.pushNamed(context, AppRoutes.conversation);
          },
        ),
        SettingItem(
          icon: AppAssets.terms,
          label: 'terms and conditions',
          onTap: () {
            Navigator.pushNamed(context, AppRoutes.terms);
          },
        ),
        SettingItem(
          icon: AppAssets.logout,
          label: 'logout',
          onTap: () {
            Navigator.pushNamed(context, AppRoutes.signIn);
          },
        ),
      ],
    );
  }
}

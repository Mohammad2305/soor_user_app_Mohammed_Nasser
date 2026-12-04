import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:soor_user_app/core/const/assets.dart';
import 'package:soor_user_app/core/extensions/paddings.dart';
import 'package:soor_user_app/core/extensions/strings.dart';
import 'package:soor_user_app/core/routes/routes.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_success/widgets/order_navigate_actions.dart';
import '../../../../../../core/const/colors.dart';
import '../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../core/widgets/custom_button.dart';

class OrderSuccess extends StatelessWidget {
  const OrderSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
          child: Column(
            children: [
              Container(
                decoration: AppBoxDecoration.filledContainer(
                  Colors.red,
                  200.r,
                ).copyWith(gradient: AppColors.primaryGradientColor),
                padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 30.h),
                child: SvgPicture.asset(AppAssets.successOrder),
              ).onlyPadding(top: 158.h, bottom: 40.h),
              Text(
                "success!️".firstCharacterUpper,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Text(
                "the order is booking successfully".firstCharacterUpper,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Spacer(),
              OrderNavigateActions(),
            ],
          ),
        ),
      ),
    );
  }
}

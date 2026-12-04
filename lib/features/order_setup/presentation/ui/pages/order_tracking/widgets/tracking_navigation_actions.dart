import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart';
import 'package:soor_user_app/core/const/main_const.dart';
import 'package:soor_user_app/core/extensions/paddings.dart';
import 'package:soor_user_app/core/themes/app_text_styles.dart';
import 'package:soor_user_app/features/order_setup/data/models/progress_step_model.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/details/widgets/count_duration_container.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/extra_doing.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/rating_doing.dart';
import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/extensions/strings.dart';
import '../../../../../../../core/routes/routes.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../../core/widgets/custom_button.dart';
import '../../../../manager/order_details_cubit.dart';
import '../../../widgets/count_determination.dart';

class TrackingNavigationActions extends StatelessWidget {
  const TrackingNavigationActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16.w,
      children: [
        Expanded(
          child: CustomButton(
            onTap: () {
              showBottomSheet(
                context: context,
                builder: (context) {
                  return ExtraDoing();
                },
              );
            },
            padding: EdgeInsets.symmetric(vertical: 8.h),
            decoration: AppBoxDecoration.filledContainer(
              Colors.transparent,
              8.r,
            ).copyWith(border: Border.all(color: AppColors.mainColor)),
            textColor: AppColors.mainColor,
            label: "extend extra time".firstCharacterUpper,
          ),
        ),
        Expanded(
          child: CustomButton(
            onTap: () {
              showBottomSheet(
                context: context,
                builder: (context) {
                  return RatingDoing();
                },
              );
            },
            padding: EdgeInsets.symmetric(vertical: 8.h),
            allowed: items[2].state == MainAppConst.finished,
            decoration: AppBoxDecoration.filledContainer(
              items[2].state == MainAppConst.finished
                  ? AppColors.mainColor
                  : AppColors.mainColor.withAlpha(600),
              8.r,
            ),
            textColor: Colors.white,
            label: "rating".firstCharacterUpper,
          ),
        ),
      ],
    );
  }
}

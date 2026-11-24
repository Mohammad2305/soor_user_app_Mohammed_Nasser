import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/features/details/presentation/manager/order_details_cubit.dart';
import 'package:soor_user_app/features/details/presentation/ui/widgets/count_determination.dart';
import '../../../../../core/const/colors.dart';
import '../../../../../core/extensions/strings.dart';
import '../../../../../core/themes/app_text_styles.dart';

class CountDurationContainer extends StatelessWidget {
  const CountDurationContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.avatarColor),
        borderRadius: BorderRadius.circular(12.r),
      ),
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      child: Column(
        spacing: 12.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "count and duration".firstCharacterUpper,
            style: AppTextStyles.textFtS16FW400.copyWith(
              color: AppColors.greyDark,
            ),
          ),
          CountDetermination(
            label: "guards required number",
            count: context.read<OrderDetailsCubit>().guardNumbers,
            addPress: (){
              context.read<OrderDetailsCubit>().addGuards();
            },
            minusPress: (){
              context.read<OrderDetailsCubit>().minusGuards();
            },
          ),
          CountDetermination(
            label: "service duration",
            count: context.read<OrderDetailsCubit>().durationHours,
            addPress: (){
              context.read<OrderDetailsCubit>().addHours();
            },
            minusPress: (){
              context.read<OrderDetailsCubit>().minusHours();
            },
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/extensions/strings.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../../core/themes/app_text_styles.dart';
import '../../../../../../order_setup/presentation/manager/order_details_cubit.dart';

class ExtraDurationSection extends StatelessWidget {
  const ExtraDurationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return context.read<OrderDetailsCubit>().extraDuration == 0
        ? SizedBox.shrink()
        : BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
            builder: (context, state) {
              return Container(
                decoration: AppBoxDecoration.filledContainer(
                  AppColors.greyDark,
                  8.r,
                ).copyWith(gradient: AppColors.greyGradientColor),
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 8.w,
                  vertical: 8.h,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "extend extra time".firstCharacterUpper,
                      style: AppTextStyles.textFtS16FW600,
                    ),
                    Text(
                      "${context.read<OrderDetailsCubit>().extraDuration} hours"
                          .firstCharacterUpper,
                      style: AppTextStyles.textFtS16FW600,
                    ),
                  ],
                ),
              );
            },
          );
  }
}

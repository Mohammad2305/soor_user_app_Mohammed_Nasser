import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/extensions/paddings.dart';
import '../../../../../../../core/extensions/strings.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../../core/themes/app_text_styles.dart';
import '../../../../../../../core/widgets/custom_button.dart';
import '../../../../manager/order_details_cubit.dart';
import '../../../widgets/count_determination.dart';

class ExtraDoing extends StatelessWidget {
  const ExtraDoing({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "extend extra time".firstCharacterUpper,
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
                  return CountDetermination(
                    label: "service duration",
                    count: context.read<OrderDetailsCubit>().extraDuration,
                    addPress: () {
                      context.read<OrderDetailsCubit>().addExtraHours();
                    },
                    minusPress: () {
                      context.read<OrderDetailsCubit>().minusExtraHours();
                    },
                  );
                },
              ),
              CustomButton(
                onTap: () {
                  Navigator.pop(context);
                },
                decoration: AppBoxDecoration.filledContainer(
                  AppColors.mainColor,
                  12.h,
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                label: "confirm",
              ),
            ],
          ),
        ),
      ],
    );
  }
}

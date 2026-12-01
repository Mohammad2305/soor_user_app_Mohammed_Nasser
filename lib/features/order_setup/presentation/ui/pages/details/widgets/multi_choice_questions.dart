import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/extensions/main_app.dart';
import 'package:soor_user_app/core/widgets/custom_button.dart';
import '../../../../../../../../../core/const/colors.dart';
import '../../../../../../../../../core/extensions/strings.dart';
import '../../../../../../../../../core/themes/app_text_styles.dart';
import '../../../../manager/order_details_cubit.dart';

class MultiChoiceQuestions extends StatelessWidget {
  final String label;
  final List<String> choiceList;
  final int selectedIndex;

  const MultiChoiceQuestions({
    super.key,
    required this.label,
    required this.choiceList,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6.h,
      children: [
        Text(label.firstCharacterUpper, style: AppTextStyles.textFtS14FW500),
        ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return CustomButton(
              onTap: () {
                context.read<OrderDetailsCubit>().changeSelectedIndex(
                  index: index,
                  choiceLabel: label,
                );
              },
              icon: selectedIndex == index
                  ? Icon(Icons.check, color: AppColors.mainColor)
                  : SizedBox.shrink(),
              decoration: BoxDecoration(
                border: Border.all(
                  color: selectedIndex == index
                      ? AppColors.mainColor
                      : AppColors.avatarColor,
                ),
                borderRadius: BorderRadius.circular(500.r),
              ),
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
              width:
                  ((327 - 6.5 * (choiceList.length - 1)) / choiceList.length).w,
              label: choiceList[index],
            );
          },
          separatorBuilder: (context, index) {
            return SizedBox(width: 6.w);
          },
          itemCount: choiceList.length,
        ).sized(vertical: 36.h),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/features/details/presentation/ui/widgets/multi_choice_questions.dart';
import '../../../../../core/const/colors.dart';
import '../../../../../core/extensions/strings.dart';
import '../../../../../core/themes/app_text_styles.dart';
import '../../manager/order_details_cubit.dart';

class AdditionalDetails extends StatelessWidget {
  const AdditionalDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
            "additional details".firstCharacterUpper,
            style: AppTextStyles.textFtS16FW400.copyWith(
              color: AppColors.greyDark,
            ),
          ),
          MultiChoiceQuestions(
            label: "clothing type",
            choiceList: ["formal", "full suit", "casual"],
            selectedIndex: context
                .read<OrderDetailsCubit>()
                .selectedClothesIndex,
          ),
          MultiChoiceQuestions(
            label: "required language",
            choiceList: ["arabic", "english"],
            selectedIndex: context.read<OrderDetailsCubit>().selectedLanguage,
          ),
          MultiChoiceQuestions(
            label: "Is there a coordinator on your end?",
            choiceList: ["yes", "no"],
            selectedIndex: context.read<OrderDetailsCubit>().isThereCoordinator,
          ),
        ],
      ),
    );
  }
}

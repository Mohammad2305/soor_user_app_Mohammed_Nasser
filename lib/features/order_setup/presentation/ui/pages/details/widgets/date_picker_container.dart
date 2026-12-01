import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../../../../../../../../core/const/colors.dart';
import '../../../../../../../../../core/extensions/strings.dart';
import '../../../../../../../../../core/themes/app_text_styles.dart';
import '../../../../../../../../../core/widgets/custom_input.dart';
import '../../../../manager/order_details_cubit.dart';

class DatePickerContainer extends StatelessWidget {
  const DatePickerContainer({super.key});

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
            "booking details".firstCharacterUpper,
            style: AppTextStyles.textFtS16FW400.copyWith(
              color: AppColors.greyDark,
            ),
          ),
          CustomInput(
            validator: FormBuilderValidators.minLength(2),
            readOnly: true,
            inputController: context
                .read<OrderDetailsCubit>()
                .dateTimePicker,
            keyboardType: TextInputType.datetime,
            suffixIcon: IconButton(
              onPressed: () {
                context.read<OrderDetailsCubit>().openDatePicker(
                  context: context,
                );
              },
              icon: Icon(Icons.date_range),
            ),
            hintText: "enter booking date".firstCharacterUpper,
          ),
        ],
      ),
    );
  }
}

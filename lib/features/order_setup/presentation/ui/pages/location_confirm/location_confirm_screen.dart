import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../../../../../core/const/colors.dart';
import '../../../../../../core/extensions/main_app.dart';
import '../../../../../../core/extensions/paddings.dart';
import '../../../../../../core/extensions/strings.dart';
import '../../../../../../core/routes/routes.dart';
import '../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../core/themes/app_text_styles.dart';
import '../../../../../../core/widgets/custom_app_bar.dart';
import '../../../../../../core/widgets/custom_button.dart';
import '../../../../../../core/widgets/custom_input.dart';
import '../../widgets/location.dart';

class LocationConfirmScreen extends StatelessWidget {
  const LocationConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "location confirm"),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 24.h,
        children: [
          Container(
            decoration: AppBoxDecoration.filledContainer(AppColors.appBarColor, 14.r),
            padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
            child: Location(),
          ),
          Form(
            child: Column(
              spacing: 12.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "additional site data".firstCharacterUpper,
                  style: AppTextStyles.textFtS16FW600,
                ),
                CustomInput(
                  inputController: TextEditingController(),
                  hintText: "region name".capitalizeEveryWord,
                  keyboardType: TextInputType.streetAddress,
                  validator: FormBuilderValidators.minLength(2),
                ),
                CustomInput(
                  inputController: TextEditingController(),
                  hintText: "house number".capitalizeEveryWord,
                  keyboardType: TextInputType.number,
                  validator: FormBuilderValidators.minLength(2),
                ),
                CustomInput(
                  inputController: TextEditingController(),
                  hintText: "floor number".capitalizeEveryWord,
                  keyboardType: TextInputType.number,
                  validator: FormBuilderValidators.minLength(2),
                ),
                CustomInput(
                  inputController: TextEditingController(),
                  hintText: "additional details for the address".capitalizeEveryWord,
                  keyboardType: TextInputType.streetAddress,
                  validator: FormBuilderValidators.minLength(2),
                ),
                CustomButton(
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.details);
                  },
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  decoration: AppBoxDecoration.filledContainer(
                    AppColors.mainColor,
                    8.r,
                  ),
                  label: "confirm",
                ).onlyPadding(top: 150.h),
              ],
            ),
          )
        ],
      ).symmetricPadding(vertical: 13.h, horizontal: 16.w).scrolling,
    );
  }
}

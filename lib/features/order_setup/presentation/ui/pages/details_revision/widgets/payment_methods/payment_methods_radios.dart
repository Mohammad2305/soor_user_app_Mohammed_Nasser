import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../../../../core/const/colors.dart';
import '../../../../../../../../core/extensions/strings.dart';
import '../../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../../../core/themes/app_text_styles.dart';
import '../../../../../../data/models/payment_method_model.dart';

class PaymentMethodsRadios extends StatefulWidget {
  const PaymentMethodsRadios({super.key});

  @override
  State<PaymentMethodsRadios> createState() => _PaymentMethodsRadiosState();
}

class _PaymentMethodsRadiosState extends State<PaymentMethodsRadios> {
  PaymentMethodModel? selectedPaymentMethod = paymentMethods[0];

  @override
  Widget build(BuildContext context) {
    return RadioGroup(
      groupValue: selectedPaymentMethod,
      onChanged: (value) {
        setState(() {
          selectedPaymentMethod = value;
        });
      },
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
            decoration:
                AppBoxDecoration.general(
                  paymentMethods[index] == selectedPaymentMethod
                      ? AppColors.mainColor.withAlpha(100)
                      : AppColors.greyDark100,
                  8.r,
                ).copyWith(
                  border: Border.all(
                    color: paymentMethods[index] == selectedPaymentMethod
                        ? AppColors.mainColor
                        : AppColors.greyDark100,
                  ),
                ),
            child: Material(
              type: MaterialType.transparency,
              borderRadius: BorderRadius.circular(6.9),
              clipBehavior: Clip.antiAlias,
              child: RadioListTile(
                minTileHeight: 0.h,
                value: paymentMethods[index],
                minVerticalPadding: 0,
                activeColor: AppColors.mainColor,
                contentPadding: EdgeInsets.zero,
                horizontalTitleGap: 0,
                secondary: SvgPicture.asset(paymentMethods[index].icon),
                title: Text(
                  paymentMethods[index].label.firstCharacterUpper,
                  style: AppTextStyles.textFtS14FW600,
                ),
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => SizedBox(height: 8.h),
        itemCount: paymentMethods.length,
      ),
    );
  }
}

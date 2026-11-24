import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../themes/app_text_styles.dart';

class CustomInput extends StatelessWidget {
  final String? inputTitle;
  final TextEditingController inputController;
  final String hintText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool? readOnly;
  final int? maxLines;
  final int? minLines;
  final String? Function(String?)? validator;

  const CustomInput({
    super.key,
    this.inputTitle,
    required this.inputController,
    required this.hintText,
    this.suffixIcon,
    this.keyboardType,
    this.readOnly,
    this.validator, this.maxLines, this.minLines,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 3.h,
      children: [
        Text(
          inputTitle ?? "",
          style: inputTitle == null
              ? AppTextStyles.zero
              : AppTextStyles.textFtS14FW500,
        ),
        TextFormField(
          controller: inputController,
          validator: validator,
          style: AppTextStyles.textFtS14FW500,
          cursorColor: Theme.of(context).colorScheme.onPrimary,
          decoration: InputDecoration(
            hintText: hintText,
            suffixIcon: suffixIcon,
          ),
          minLines: minLines,
          maxLines: maxLines,
          keyboardType: keyboardType,
          readOnly: readOnly ?? false,
        ),
      ],
    );
  }
}

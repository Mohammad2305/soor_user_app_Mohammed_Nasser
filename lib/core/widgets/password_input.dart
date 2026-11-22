import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:soor_user_app/core/extensions/strings.dart';
import '../extensions/paddings.dart';
import '../themes/app_text_styles.dart';

class PasswordInput extends StatefulWidget {
  final String? inputTitle;
  final TextEditingController inputController;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;

  const PasswordInput({
    super.key,
    this.inputTitle,
    required this.inputController,
    this.validator,
    this.suffixIcon,
  });

  @override
  State<PasswordInput> createState() => _PasswordInputState();
}

class _PasswordInputState extends State<PasswordInput> {
  bool isSecure = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 3.h,
      children: [
        Text(
          widget.inputTitle == null
              ? "password".firstCharacterUpper
              : "${widget.inputTitle} password".firstCharacterUpper,
          style: AppTextStyles.textFtS14FW500,
        ),
        TextFormField(
          controller: widget.inputController,
          obscureText: isSecure,
          validator: FormBuilderValidators.compose([
            ?widget.validator,
            FormBuilderValidators.minLength(8),
          ]),
          style: AppTextStyles.textFtS14FW500,
          cursorColor: Theme.of(context).colorScheme.onPrimary,
          decoration: InputDecoration(
            hintText: "* " * 8,
            suffixIcon: InkWell(
              onTap: () {
                setState(() {
                  isSecure = !isSecure;
                });
              },
              child:
                  (widget.suffixIcon ??
                          Icon(
                            isSecure
                                ? Icons.remove_red_eye
                                : Icons.remove_red_eye_outlined,
                          ))
                      .onlyPadding(right: 16.w),
            ),
            suffixIconConstraints: BoxConstraints(maxWidth: 32.w),
          ),
        ),
      ],
    );
  }
}

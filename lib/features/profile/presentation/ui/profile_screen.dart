import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:soor_user_app/core/extensions/paddings.dart';
import 'package:soor_user_app/core/widgets/custom_app_bar.dart';

import '../../../../core/extensions/strings.dart';
import '../../../../core/widgets/custom_input.dart';
import '../../../../core/widgets/password_input.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> registerKey = GlobalKey<FormState>();
    TextEditingController email = TextEditingController();
    TextEditingController name = TextEditingController();
    TextEditingController password = TextEditingController();
    TextEditingController mobile = TextEditingController();
    TextEditingController confirmPassword = TextEditingController();

    return Scaffold(
      appBar: CustomAppBar(title: "profile"),
      body: Form(
        key: registerKey,
        child: Column(
          spacing: 16.h,
          children: [
            CustomInput(
              inputTitle: "phone number".firstCharacterUpper,
              inputController: mobile,
              hintText: "+966 000 000 00",
              keyboardType: TextInputType.number,
              validator: FormBuilderValidators.phoneNumber(),
              suffixIcon: InkWell(onTap: () {}, child: Icon(Icons.edit)),
            ),
            CustomInput(
              inputTitle: "email".firstCharacterUpper,
              inputController: email,
              hintText: "enter the email account",
              keyboardType: TextInputType.emailAddress,
              validator: FormBuilderValidators.email(),
              suffixIcon: InkWell(onTap: () {}, child: Icon(Icons.edit)),
            ),
            CustomInput(
              inputTitle: "name".firstCharacterUpper,
              inputController: name,
              hintText: "enter the name",
              validator: FormBuilderValidators.firstName(),
              suffixIcon: InkWell(onTap: () {}, child: Icon(Icons.edit)),
            ),
            PasswordInput(
              inputController: password,
              validator: FormBuilderValidators.password(),
              suffixIcon: InkWell(onTap: () {}, child: Icon(Icons.edit)),
            ),
            PasswordInput(
              inputTitle: "confirm",
              inputController: confirmPassword,
              validator: FormBuilderValidators.password(),
              suffixIcon: InkWell(onTap: () {}, child: Icon(Icons.edit)),
            ),
          ],
        ),
      ).symmetricPadding(vertical: 8.h, horizontal: 16.w),
    );
  }
}

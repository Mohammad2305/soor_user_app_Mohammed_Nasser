import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/features/auth/location.dart';
import '../../../../core/extensions/main_app.dart';
import '../../../../core/extensions/paddings.dart';
import '../../../../core/widgets/custom_app_bar.dart';

class DetailsRevisionScreen extends StatelessWidget {
  const DetailsRevisionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "details revision"),
      body: Column(
        children: [
          Location(),
        ],
      ).symmetricPadding(vertical: 16.h, horizontal: 16.w).scrolling,
    );
  }
}

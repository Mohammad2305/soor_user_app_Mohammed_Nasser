import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/widgets/custom_app_bar.dart';

import '../../../../core/extensions/paddings.dart';
import 'widgets/conversation_item.dart';


class ConversationScreen extends StatelessWidget {
  const ConversationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "conversations",),
      body: ListView.separated(
        itemBuilder: (BuildContext context, int index) {
          return ConversationItem(count: 2,);
        },
        separatorBuilder: (BuildContext context, int index) {
          return SizedBox(height: 16.h);
        },
        itemCount: 3,
      ).symmetricPadding(horizontal: 15.w, vertical: 16.h),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/extensions/main_app.dart';
import 'package:soor_user_app/core/extensions/paddings.dart';
import 'package:soor_user_app/core/themes/app_text_styles.dart';
import 'package:soor_user_app/core/widgets/custom_app_bar.dart';
import 'package:soor_user_app/features/terms/data/terms.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "terms and conditions"),
      body: Column(
        spacing: 20.h,
        children: [
          Text(Terms.intro, style: AppTextStyles.textFtS16FW400),
          ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Terms.sections[index].title,
                    style: AppTextStyles.textFtS16FW400,
                  ),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, number) {
                      return Column(
                        children: [
                          Text(
                            Terms.sections[index].items[number],
                            style: AppTextStyles.textFtS16FW400,
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 5.h);
                    },
                    itemCount: Terms.sections[index].items.length,
                  ),
                ],
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: 20.h);
            },
            itemCount: Terms.sections.length,
          ),
        ],
      ).symmetricPadding(horizontal: 16.w, vertical: 16.h).scrolling,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/extensions/strings.dart';
import '../../../../../../../core/themes/app_boxes_decoration.dart';
import '../../../../../../../core/themes/app_text_styles.dart';

class LocationSearchAppBar extends StatelessWidget {
  const LocationSearchAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppBoxDecoration.filledContainer(AppColors.appBarColor, 0),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      height: 56.h,
      child: Row(
        spacing: 8.w,
        children: [
          Expanded(
            child: SearchBar(
              leading: Icon(Icons.search),
              backgroundColor: WidgetStateProperty.fromMap({
                WidgetState.error: Colors.red,
                WidgetState.hovered & WidgetState.focused:
                Colors.blueAccent,
                WidgetState.focused: Color(0xff212121),
                ~WidgetState.disabled: Colors.black,
              }),
              hintText: "search for a location".firstCharacterUpper,
              hintStyle: WidgetStateMapper({
                WidgetState.any: AppTextStyles.textFtS14FW500,
              }),
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: CircleAvatar(
              backgroundColor: Color(0xff212121),
              child: Icon(
                Icons.arrow_forward,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderTrackingAppBar extends StatelessWidget implements PreferredSizeWidget{
  final Widget title;
  final Widget? leading;
  final void Function()? onLeadingTap;
  const OrderTrackingAppBar({super.key, required this.title, this.leading, this.onLeadingTap});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      actionsPadding: EdgeInsets.symmetric(horizontal: 4.w),
      leading: InkWell(
        onTap: onLeadingTap,
        child: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.surface,
          child: leading,
        ),
      ),
      title: title,
      centerTitle: true,
      actions: [
        InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: CircleAvatar(
            backgroundColor: Theme.of(context).colorScheme.surface,
            child: Icon(
              Icons.arrow_forward,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ),
      ],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size(375.w, 58.h);
}

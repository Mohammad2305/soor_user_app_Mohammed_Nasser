import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/extensions/main_app.dart';
import 'package:soor_user_app/core/extensions/paddings.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/widgets/booking_details_container.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/order_tracking_app_bar.dart';
import '../../../../../../core/extensions/strings.dart';
import '../../../../../../core/themes/app_text_styles.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OrderTrackingAppBar(
        leading: Icon(Icons.textsms_rounded),
        onLeadingTap: () {},
        title: Text(
          ("#12336455").firstCharacterUpper,
          style: AppTextStyles.textFtS16FW400,
        ),
      ),
      body: Column(
        children: [
          BookingDetailsContainer(isBooked: true,)
        ],
      ).symmetricPadding(vertical: 16.h, horizontal: 16.w).scrolling,
    );
  }
}

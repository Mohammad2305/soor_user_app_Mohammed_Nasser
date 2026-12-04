import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/extensions/main_app.dart';
import 'package:soor_user_app/core/extensions/paddings.dart';
import 'package:soor_user_app/core/routes/routes.dart';
import 'package:soor_user_app/features/layout/presentation/ui/layouts/home/widgets/extra_duration.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/order_state_progress_container.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/selected_payment_method.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/tracking_navigation_actions.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/widgets/booking_details_container.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/order_tracking_app_bar.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/widgets/payments_summarize_container.dart';
import '../../../../../../core/extensions/strings.dart';
import '../../../../../../core/themes/app_text_styles.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OrderTrackingAppBar(
        leading: Icon(Icons.textsms_rounded),
        onLeadingTap: () {
          Navigator.pushNamed(context, AppRoutes.chatting);
        },
        title: Text(
          ("#12336455").firstCharacterUpper,
          style: AppTextStyles.textFtS16FW400,
        ),
      ),
      body: Column(
        spacing: 12.h,
        children: [
          BookingDetailsContainer(isBooked: true),
          ExtraDurationSection(),
          SelectedPaymentMethod(),
          PaymentsSummarizeContainer(),
          OrderStateProgressContainer(),
          TrackingNavigationActions(),
        ],
      ).symmetricPadding(vertical: 16.h, horizontal: 16.w).scrolling,
    );
  }
}

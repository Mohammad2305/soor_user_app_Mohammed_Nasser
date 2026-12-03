import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:soor_user_app/core/const/assets.dart';
import 'package:soor_user_app/core/extensions/main_app.dart';
import 'package:soor_user_app/core/extensions/paddings.dart';
import 'package:soor_user_app/features/order_setup/data/models/payment_method_model.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/order_state_progress_container.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/selected_payment_method.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/widgets/booking_details_container.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/pages/order_tracking/widgets/order_tracking_app_bar.dart';
import 'package:soor_user_app/features/order_setup/presentation/ui/widgets/payments_summarize_container.dart';
import '../../../../../../core/const/colors.dart';
import '../../../../../../core/extensions/strings.dart';
import '../../../../../../core/themes/app_boxes_decoration.dart';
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
        spacing: 12.h,
        children: [
          BookingDetailsContainer(isBooked: true),
          SelectedPaymentMethod(),
          PaymentsSummarizeContainer(),
          OrderStateProgressContainer(),
        ],
      ).symmetricPadding(vertical: 16.h, horizontal: 16.w).scrolling,
    );
  }
}

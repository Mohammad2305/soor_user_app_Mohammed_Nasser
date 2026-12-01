import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/extensions/main_app.dart';
import '../../../../../../core/extensions/paddings.dart';
import '../../../../../../core/widgets/custom_app_bar.dart';
import '../../widgets/location.dart';
import '../../widgets/booking_details_container.dart';
import 'widgets/custom_bottom_sheet.dart';
import 'widgets/payment_methods/payment_methods.dart';
import 'widgets/payments_summarize/payments_summarize_container.dart';

class DetailsRevisionScreen extends StatelessWidget {
  const DetailsRevisionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "details revision"),
      body: Stack(
        children: [
          Column(
            spacing: 16.h,
            children: [
              Location(),
              BookingDetailsContainer(isBooked: false,),
              PaymentMethods(),
              PaymentsSummarizeContainer().onlyPadding(bottom: 150.h),
            ],
          ).symmetricPadding(vertical: 16.h, horizontal: 16.w).scrolling,
          CustomBottomSheet(),
        ],
      ),
    );
  }
}

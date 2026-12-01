import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'booking_details_formula.dart';

class HiddenInfo extends StatelessWidget {
  final bool isAppear;

  const HiddenInfo({super.key, required this.isAppear});

  @override
  Widget build(BuildContext context) {
    return isAppear
        ? Column(
            spacing: 8.h,
            children: [
              Row(
                children: [
                  BookingDetailsFormula(
                    title: "service duration",
                    description: "4 hours",
                  ),
                  BookingDetailsFormula(
                    title: "coordinator",
                    description: "yes",
                  ),
                ],
              ),
              Row(
                children: [
                  BookingDetailsFormula(
                    title: "clothes type",
                    description: "formal",
                  ),
                  BookingDetailsFormula(
                    title: "required language",
                    description: "arabic",
                  ),
                ],
              ),
            ],
          )
        : const SizedBox.shrink();
  }
}

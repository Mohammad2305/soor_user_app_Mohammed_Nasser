import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/extensions/strings.dart';
import 'package:soor_user_app/features/order_setup/presentation/manager/order_details_cubit.dart';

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
                    description:
                        "${context.read<OrderDetailsCubit>().durationHours.toString()} riyals"
                            .capitalizeEveryWord,
                  ),
                  BookingDetailsFormula(
                    title: "coordinator",
                    description:
                        context.read<OrderDetailsCubit>().isThereCoordinator ==
                            0
                        ? "yes"
                        : "no",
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

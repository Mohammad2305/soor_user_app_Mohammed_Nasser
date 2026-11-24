import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_user_app/core/extensions/main_app.dart';
import 'package:soor_user_app/core/extensions/paddings.dart';
import 'package:soor_user_app/core/extensions/strings.dart';
import 'package:soor_user_app/core/widgets/custom_app_bar.dart';
import 'package:soor_user_app/features/details/presentation/ui/widgets/additional_details.dart';
import 'package:soor_user_app/features/details/presentation/ui/widgets/count_duration_container.dart';
import 'package:soor_user_app/features/details/presentation/ui/widgets/date_picker_container.dart';
import '../../../../core/const/colors.dart';
import '../../../../core/routes/routes.dart';
import '../../../../core/themes/app_boxes_decoration.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_input.dart';
import '../manager/order_details_cubit.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "details"),
      body: BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
        builder: (context, state) {
          return Form(
            key: context.read<OrderDetailsCubit>().detailsForm,
            child: Column(
              spacing: 16.h,
              children: [
                DatePickerContainer(),
                CountDurationContainer(),
                AdditionalDetails(),
                CustomInput(
                  inputController: context.read<OrderDetailsCubit>().notes,
                  hintText: "additional notes",
                  minLines: 6,
                ),
                CustomButton(
                  onTap: () {
                    if (context
                        .read<OrderDetailsCubit>()
                        .detailsForm
                        .currentState!
                        .validate()) {
                      Navigator.pushNamed(context, AppRoutes.detailsRevision);
                    }
                  },
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  decoration: AppBoxDecoration.general(
                    AppColors.mainColor,
                    8.r,
                  ),
                  label: "(1500 riyals) order".capitalizeEveryWord,
                ),
              ],
            ).symmetricPadding(vertical: 16.h, horizontal: 16.w).scrolling,
          );
        },
      ),
    );
  }
}

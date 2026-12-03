import 'package:flutter/material.dart';
import 'package:soor_user_app/core/const/colors.dart';

class GuardsStateModel {
  final Color lower;
  final Color middle;
  final Color upper;

  const GuardsStateModel({
    required this.lower,
    required this.middle,
    required this.upper,
  });
}

List<GuardsStateModel> items = [
  GuardsStateModel(
    lower: AppColors.hiddenSapphire,
    middle: AppColors.primary,
    upper: Colors.white,
  ),
  GuardsStateModel(
    lower: AppColors.hiddenSapphire,
    middle: AppColors.hiddenSapphire,
    upper: Colors.white,
  ),
  GuardsStateModel(
    lower: AppColors.hiddenSapphire,
    middle: AppColors.hiddenSapphire,
    upper: AppColors.hiddenSapphire,
  ),
];

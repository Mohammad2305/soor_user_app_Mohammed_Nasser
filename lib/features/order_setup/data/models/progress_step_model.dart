import 'package:flutter/material.dart';
import 'package:soor_user_app/core/const/main_const.dart';
import 'package:soor_user_app/core/const/main_const.dart';
import 'package:soor_user_app/core/const/main_const.dart';

class ProgressStepModel {
  final String title;
  final String description;
  final String state;

  const ProgressStepModel({required this.title, required this.description, required this.state});
}

List<ProgressStepModel> items = [
  ProgressStepModel(
    title: "guards accept",
    description: "A guard has accepted your request and is getting ready.",
    state: MainAppConst.finished
  ),
  ProgressStepModel(
    title: "guards arrived",
    description: "The guard has reached your location.",
    state: MainAppConst.processing
  ),
  ProgressStepModel(
    title: "guards finish",
    description: "The service is complete. Thank you for choosing us.",
    state: MainAppConst.not
  ),
];

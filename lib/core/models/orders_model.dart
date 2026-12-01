import 'package:flutter/material.dart';

import '../const/colors.dart';

class OrdersModel {
  final String orderState;
  final String startClock;
  final String endClock;
  final double cost;
  final Color? color;

  OrdersModel({
    required this.orderState,
    required this.startClock,
    required this.endClock,
    required this.cost,
    required this.color,
  });
}

List<OrdersModel> orders = [
  OrdersModel(
    orderState: "finish",
    startClock: "08:00 PM",
    endClock: "11:00 PM",
    cost: 1600,
    color: AppColors.stateColor["finish"],
  ),
  OrdersModel(
    orderState: "accepted",
    startClock: "08:00 PM",
    endClock: "11:00 PM",
    cost: 1600,
    color: AppColors.stateColor["accepted"],
  ),
  OrdersModel(
    orderState: "arrived",
    startClock: "08:00 PM",
    endClock: "11:00 PM",
    cost: 1600,
    color: AppColors.stateColor["arrived"],
  ),
  OrdersModel(
    orderState: "on review",
    startClock: "08:00 PM",
    endClock: "11:00 PM",
    cost: 1600,
    color: AppColors.stateColor["on review"],
  ),
];

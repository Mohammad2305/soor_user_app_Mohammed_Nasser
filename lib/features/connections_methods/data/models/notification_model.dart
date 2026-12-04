import 'package:flutter/material.dart';

class NotificationModel {
  final DateTime dateTime;
  final TimeOfDay timeOfDay;
  final String title;
  final String message;

  const NotificationModel({
    required this.dateTime,
    required this.timeOfDay,
    required this.title,
    required this.message,
  });
}


final now = DateTime.now();
final today = DateTime(now.year, now.month, now.day);
final yesterday = today.subtract(const Duration(days: 1));

final List<NotificationModel> notifications = [
  // اليوم
  NotificationModel(
    dateTime: today,
    timeOfDay: const TimeOfDay(hour: 12+4, minute: 12),
    title: 'success request.',
    message: 'The guard is on his way.',
  ),
  NotificationModel(
    dateTime: today,
    timeOfDay: const TimeOfDay(hour: 12+4, minute: 12),
    title: 'success request.',
    message: 'The guard is on his way.',
  ),
  // امس
  NotificationModel(
    dateTime: yesterday,
    timeOfDay: const TimeOfDay(hour: 12+3, minute: 12),
    title: 'success request.',
    message: 'The guard is on his way.',
  ),
  // 30-10-2025
  NotificationModel(
    dateTime: DateTime(2025, 10, 30),
    timeOfDay: const TimeOfDay(hour: 12+10, minute: 30),
    title: 'success request.',
    message: 'The guard is on his way.',
  ),
  NotificationModel(
    dateTime: DateTime(2000, 5, 23),
    timeOfDay: const TimeOfDay(hour: 12+5, minute: 3),
    title: 'success request.',
    message: 'The guard is on his way.',
  ),
];
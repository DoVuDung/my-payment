import 'package:flutter/material.dart';

class CategoryData {
  final String name;
  final double amount;
  final String currency;
  final double percentage;
  final Color color;

  const CategoryData({
    required this.name,
    required this.amount,
    required this.currency,
    required this.percentage,
    required this.color,
  });
}

class SubscriptionOverview {
  final int active;
  final int cancelled;
  final int freeTrials;
  final int total;

  const SubscriptionOverview({
    required this.active,
    required this.cancelled,
    required this.freeTrials,
    required this.total,
  });
}

class InsightData {
  final List<CategoryData> categories;
  final SubscriptionOverview subscriptionOverview;
  final double totalAmount;
  final String currency;
  final int overduePayments;

  const InsightData({
    required this.categories,
    required this.subscriptionOverview,
    required this.totalAmount,
    required this.currency,
    required this.overduePayments,
  });
}

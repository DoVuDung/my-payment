import 'package:flutter/material.dart';

enum SubscriptionStatus {
  active,
  cancelled,
  trial,
  overdue,
}

class Subscription {
  final String id;
  final String name;
  final String logoUrl;
  final double amount;
  final String currency;
  final DateTime nextRenewal;
  final SubscriptionStatus status;
  final String category;
  final int daysUntilRenewal;

  const Subscription({
    required this.id,
    required this.name,
    required this.logoUrl,
    required this.amount,
    required this.currency,
    required this.nextRenewal,
    required this.status,
    required this.category,
    required this.daysUntilRenewal,
  });

  String get statusText {
    switch (status) {
      case SubscriptionStatus.active:
        if (daysUntilRenewal == 0) return 'Renews today';
        if (daysUntilRenewal == 1) return 'Renews tomorrow';
        return 'Renews in $daysUntilRenewal days';
      case SubscriptionStatus.cancelled:
        return 'CANCELLED';
      case SubscriptionStatus.trial:
        if (daysUntilRenewal == 0) return 'Trial ends today';
        if (daysUntilRenewal == 1) return 'Trial ends tomorrow';
        return 'Trial ends in $daysUntilRenewal days';
      case SubscriptionStatus.overdue:
        return 'OVERDUE';
    }
  }

  Color get statusColor {
    switch (status) {
      case SubscriptionStatus.active:
        if (daysUntilRenewal <= 7) return Colors.red;
        if (daysUntilRenewal <= 14) return Colors.orange;
        return Colors.green;
      case SubscriptionStatus.cancelled:
        return Colors.grey;
      case SubscriptionStatus.trial:
        return Colors.purple;
      case SubscriptionStatus.overdue:
        return Colors.red;
    }
  }

  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      id: json['id'],
      name: json['name'],
      logoUrl: json['logoUrl'],
      amount: json['amount'].toDouble(),
      currency: json['currency'],
      nextRenewal: DateTime.parse(json['nextRenewal']),
      status: SubscriptionStatus.values[json['status']],
      category: json['category'],
      daysUntilRenewal: json['daysUntilRenewal'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'logoUrl': logoUrl,
      'amount': amount,
      'currency': currency,
      'nextRenewal': nextRenewal.toIso8601String(),
      'status': status.index,
      'category': category,
      'daysUntilRenewal': daysUntilRenewal,
    };
  }
}

import 'package:flutter/material.dart';
import '../models/subscription.dart';
import '../utils/currency_utils.dart' as MyCurrencyUtils;

class SubscriptionCard extends StatelessWidget {
  final Subscription subscription;
  final String displayCurrency;

  const SubscriptionCard({
    super.key,
    required this.subscription,
    required this.displayCurrency,
  });

  @override
  Widget build(BuildContext context) {
    final convertedAmount = MyCurrencyUtils.CurrencyUtils.convertCurrency(
      subscription.amount,
      subscription.currency,
      displayCurrency,
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Logo placeholder
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _getIconForSubscription(subscription.name),
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(width: 16),
          
          // Subscription details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subscription.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    if (subscription.status == SubscriptionStatus.trial)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.purple,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'TRIAL',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    if (subscription.status == SubscriptionStatus.cancelled)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'CANCELLED',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    if (subscription.status == SubscriptionStatus.trial ||
                        subscription.status == SubscriptionStatus.cancelled)
                      const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        subscription.statusText,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                
                // Progress bar for active subscriptions
                if (subscription.status == SubscriptionStatus.active)
                  Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: _getProgressFactor(),
                      child: Container(
                        decoration: BoxDecoration(
                          color: subscription.statusColor,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          
          // Amount and add button
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
                Text(
                  MyCurrencyUtils.CurrencyUtils.formatCurrency(convertedAmount, currency: displayCurrency),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (subscription.name == 'Claude Code')
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  child: FloatingActionButton.small(
                    onPressed: () {},
                    backgroundColor: Colors.blue,
                    child: const Icon(Icons.add, color: Colors.white),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _getIconForSubscription(String name) {
    switch (name.toLowerCase()) {
      case 'amazon prime':
        return Icons.shopping_bag;
      case 'pubg':
        return Icons.sports_esports;
      case 'gym':
        return Icons.fitness_center;
      case 'netflix':
        return Icons.movie;
      case 'spotify':
        return Icons.music_note;
      case 'claude code':
        return Icons.code;
      case 'cursor':
        return Icons.edit;
      default:
        return Icons.apps;
    }
  }

  double _getProgressFactor() {
    if (subscription.daysUntilRenewal <= 7) return 0.9;
    if (subscription.daysUntilRenewal <= 14) return 0.7;
    if (subscription.daysUntilRenewal <= 21) return 0.5;
    return 0.3;
  }
}

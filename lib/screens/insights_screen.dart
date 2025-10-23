import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/insight_data.dart';
import '../utils/currency_utils.dart';
import '../widgets/insights_chart.dart';
import '../widgets/category_breakdown.dart';
import '../widgets/subscription_overview.dart' as WidgetOverview;
import '../widgets/smart_recommendations.dart';
import '../state/app_state.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  bool isMonthly = true;

  // Sample data - in a real app, this would come from a service
  final InsightData _insightData = const InsightData(
    categories: [
      CategoryData(
        name: 'Productivity',
        amount: 200.00,
        currency: 'USD',
        percentage: 73.0,
        color: Colors.green,
      ),
      CategoryData(
        name: 'Entertainment',
        amount: 62.96,
        currency: 'USD',
        percentage: 23.0,
        color: Colors.red,
      ),
      CategoryData(
        name: 'Gaming',
        amount: 12.00,
        currency: 'USD',
        percentage: 4.0,
        color: Colors.purple,
      ),
    ],
    subscriptionOverview: SubscriptionOverview(
      active: 8,
      cancelled: 1,
      freeTrials: 1,
      total: 9,
    ),
    totalAmount: 274.96,
    currency: 'USD',
    overduePayments: 19,
  );

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights'),
        actions: [
          ValueListenableBuilder<String>(
            valueListenable: appState.currencyCode,
            builder: (_, value, __) {
              return PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert),
                initialValue: value,
                onSelected: (String v) => appState.currencyCode.value = v,
                itemBuilder: (BuildContext context) {
                  return CurrencyUtils.getSupportedCurrencies().map((String currency) {
                    return PopupMenuItem<String>(
                      value: currency,
                      child: Text('${CurrencyUtils.getCurrencyName(currency)} ($currency)'),
                    );
                  }).toList();
                },
              );
            },
          ),
        ],
      ),
      body: ValueListenableBuilder<String>(
        valueListenable: appState.currencyCode,
        builder: (context, currentCurrency, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Insights Chart Card
                InsightsChart(
                  currency: currentCurrency,
                  isMonthly: isMonthly,
                ),
                const SizedBox(height: 16),
                
                // Category Breakdown Card
                CategoryBreakdown(
                  categories: _insightData.categories,
                  currency: currentCurrency,
                  isMonthly: isMonthly,
                  onToggleChanged: (value) {
                    setState(() {
                      isMonthly = value;
                    });
                  },
                ),
                const SizedBox(height: 16),
                
                // Subscriptions Overview Card
                WidgetOverview.SubscriptionOverview(
                  overview: _insightData.subscriptionOverview,
                ),
                const SizedBox(height: 16),
                
                // Smart Recommendations
                SmartRecommendations(
                  overduePayments: _insightData.overduePayments,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

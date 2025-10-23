import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/insight_data.dart';
import '../utils/currency_utils.dart' as MyCurrencyUtils;

class CategoryBreakdown extends StatelessWidget {
  final List<CategoryData> categories;
  final String currency;
  final bool isMonthly;
  final ValueChanged<bool> onToggleChanged;

  const CategoryBreakdown({
    super.key,
    required this.categories,
    required this.currency,
    required this.isMonthly,
    required this.onToggleChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Category Breakdown',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'By spending amount',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          
          // Toggle buttons
          Row(
            children: [
              _buildToggleButton('Monthly', isMonthly),
              const SizedBox(width: 8),
              _buildToggleButton('Yearly', !isMonthly),
            ],
          ),
          const SizedBox(height: 20),
          
          // Chart and legend
          Row(
            children: [
              // Donut chart
              SizedBox(
                width: 120,
                height: 120,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 40,
                    sections: _buildPieChartSections(),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              
              // Legend
              Expanded(
                child: Column(
                  children: categories.map((category) {
                    final convertedAmount = MyCurrencyUtils.CurrencyUtils.convertCurrency(
                      category.amount,
                      category.currency,
                      currency,
                    );
                    
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: category.color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  category.name,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  '${MyCurrencyUtils.CurrencyUtils.formatCurrency(convertedAmount, currency: currency)} (${category.percentage.toInt()}%)',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildToggleButton(String text, bool isSelected) {
    return GestureDetector(
      onTap: () => onToggleChanged(text == 'Monthly'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey[600],
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  List<PieChartSectionData> _buildPieChartSections() {
    return categories.map((category) {
      return PieChartSectionData(
        color: category.color,
        value: category.percentage,
        title: '',
        radius: 50,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }
}

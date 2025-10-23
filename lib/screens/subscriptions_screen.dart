import 'package:flutter/material.dart';
import '../models/subscription.dart';
import '../utils/currency_utils.dart' as MyCurrencyUtils;
import '../widgets/subscription_card.dart';
import 'add_subscription_screen.dart';
import '../state/app_state.dart';

class SubscriptionsScreen extends StatefulWidget {
  const SubscriptionsScreen({super.key});

  @override
  State<SubscriptionsScreen> createState() => _SubscriptionsScreenState();
}

class _SubscriptionsScreenState extends State<SubscriptionsScreen> {
  String? selectedCurrency; // from global state
  String searchQuery = '';
  bool isGridView = false;
  String selectedTimeframe = 'Month';

  // Filter state
  SubscriptionStatus? statusFilter;
  String sortBy = '-nextRenewal';

  // Sample subscription data
  final List<Subscription> _subscriptions = [
    Subscription(
      id: '1',
      name: 'Amazon Prime',
      logoUrl: 'assets/images/amazon.png',
      amount: 14.99,
      currency: 'USD',
      nextRenewal: DateTime.now(),
      status: SubscriptionStatus.active,
      category: 'Entertainment',
      daysUntilRenewal: 0,
    ),
    Subscription(
      id: '2',
      name: 'PUBG',
      logoUrl: 'assets/images/pubg.png',
      amount: 3.00,
      currency: 'USD',
      nextRenewal: DateTime.now().add(const Duration(days: 6)),
      status: SubscriptionStatus.active,
      category: 'Gaming',
      daysUntilRenewal: 6,
    ),
    Subscription(
      id: '3',
      name: 'Gym',
      logoUrl: 'assets/images/gym.png',
      amount: 29.99,
      currency: 'USD',
      nextRenewal: DateTime.now().add(const Duration(days: 16)),
      status: SubscriptionStatus.active,
      category: 'Health',
      daysUntilRenewal: 16,
    ),
    Subscription(
      id: '4',
      name: 'Netflix',
      logoUrl: 'assets/images/netflix.png',
      amount: 7.99,
      currency: 'USD',
      nextRenewal: DateTime.now().add(const Duration(days: 21)),
      status: SubscriptionStatus.active,
      category: 'Entertainment',
      daysUntilRenewal: 21,
    ),
    Subscription(
      id: '5',
      name: 'Spotify',
      logoUrl: 'assets/images/spotify.png',
      amount: 0.00,
      currency: 'USD',
      nextRenewal: DateTime.now().add(const Duration(days: 61)),
      status: SubscriptionStatus.trial,
      category: 'Entertainment',
      daysUntilRenewal: 61,
    ),
    Subscription(
      id: '6',
      name: 'Claude Code',
      logoUrl: 'assets/images/claude.png',
      amount: 200.00,
      currency: 'USD',
      nextRenewal: DateTime.now().add(const Duration(days: 30)),
      status: SubscriptionStatus.active,
      category: 'Productivity',
      daysUntilRenewal: 30,
    ),
    Subscription(
      id: '7',
      name: 'Cursor',
      logoUrl: 'assets/images/cursor.png',
      amount: 20.00,
      currency: 'USD',
      nextRenewal: DateTime.now().add(const Duration(days: 30)),
      status: SubscriptionStatus.cancelled,
      category: 'Productivity',
      daysUntilRenewal: 30,
    ),
  ];

  List<Subscription> get filteredSubscriptions {
    final filtered = _subscriptions.where((subscription) {
      final matchesSearch = subscription.name.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesStatus = statusFilter == null || subscription.status == statusFilter;
      return matchesSearch && matchesStatus;
    }).toList();

    // simple sort
    if (sortBy == 'amount') {
      filtered.sort((a, b) => a.amount.compareTo(b.amount));
    } else if (sortBy == '-amount') {
      filtered.sort((a, b) => b.amount.compareTo(a.amount));
    } else if (sortBy == 'nextRenewal') {
      filtered.sort((a, b) => a.nextRenewal.compareTo(b.nextRenewal));
    } else if (sortBy == '-nextRenewal') {
      filtered.sort((a, b) => b.nextRenewal.compareTo(a.nextRenewal));
    }
    return filtered;
  }

  double get totalAmount {
    final currency = selectedCurrency ?? 'USD';
    return filteredSubscriptions
        .where((sub) => sub.status == SubscriptionStatus.active)
        .fold(0.0, (sum, sub) {
      final convertedAmount = MyCurrencyUtils.CurrencyUtils.convertCurrency(
        sub.amount,
        sub.currency,
        currency,
      );
      return sum + convertedAmount;
    });
  }

  Future<void> _openAddSubscription() async {
    final currency = selectedCurrency ?? 'USD';
    final Subscription? created = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AddSubscriptionScreen(defaultCurrency: currency),
      ),
    );
    if (created != null) {
      setState(() {
        _subscriptions.insert(0, created);
      });
    }
  }

  void _openFilterSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Filter', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  _chipFilter('All', null),
                  _chipFilter('Active', SubscriptionStatus.active),
                  _chipFilter('Trial', SubscriptionStatus.trial),
                  _chipFilter('Cancelled', SubscriptionStatus.cancelled),
                  _chipFilter('Overdue', SubscriptionStatus.overdue),
                ],
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Apply'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openSortSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            const Text('Sort by', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            RadioListTile<String>(value: '-nextRenewal', groupValue: sortBy, onChanged: (v){ setState(()=> sortBy = v!); Navigator.pop(context); }, title: const Text('Next renewal (desc)')),
            RadioListTile<String>(value: 'nextRenewal', groupValue: sortBy, onChanged: (v){ setState(()=> sortBy = v!); Navigator.pop(context); }, title: const Text('Next renewal (asc)')),
            RadioListTile<String>(value: '-amount', groupValue: sortBy, onChanged: (v){ setState(()=> sortBy = v!); Navigator.pop(context); }, title: const Text('Amount (high → low)')),
            RadioListTile<String>(value: 'amount', groupValue: sortBy, onChanged: (v){ setState(()=> sortBy = v!); Navigator.pop(context); }, title: const Text('Amount (low → high)')),
            const SizedBox(height: 12),
          ],
        );
      },
    );
  }

  Widget _chipFilter(String label, SubscriptionStatus? value) {
    final selected = statusFilter == value || (value == null && statusFilter == null && label == 'All');
    return ChoiceChip(
      selected: selected,
      label: Text(label),
      onSelected: (_) => setState(() => statusFilter = value),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    selectedCurrency ??= appState.currencyCode.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Subscriptions'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _openAddSubscription,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddSubscription,
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: ValueListenableBuilder<String>(
        valueListenable: appState.currencyCode,
        builder: (context, currency, _) {
          selectedCurrency = currency;
          return Column(
            children: [
              // Search and Filter Bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Search Bar
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextField(
                        onChanged: (value) => setState(() => searchQuery = value),
                        decoration: const InputDecoration(
                          hintText: 'Search subscriptions',
                          prefixIcon: Icon(Icons.search),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    
                    // Filter and Sort Row
                    Row(
                      children: [
                        // Filter Button
                        GestureDetector(
                          onTap: _openFilterSheet,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.filter_list, size: 16, color: Colors.grey[600]),
                                const SizedBox(width: 4),
                                Text('Filter', style: TextStyle(color: Colors.grey[600])),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        
                        // Sort Button
                        GestureDetector(
                          onTap: _openSortSheet,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.keyboard_arrow_up, size: 16, color: Colors.white),
                                SizedBox(width: 4),
                                Text('Sort', style: TextStyle(color: Colors.white)),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(),
                        
                        // View Toggle
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => setState(() => isGridView = false),
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: !isGridView ? Colors.blue : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.view_list,
                                  color: !isGridView ? Colors.white : Colors.grey[600],
                                  size: 20,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () => setState(() => isGridView = true),
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: isGridView ? Colors.blue : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.grid_view,
                                  color: isGridView ? Colors.white : Colors.grey[600],
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Subscriptions List or Grid
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: isGridView
                      ? GridView.builder(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 1.6,
                          ),
                          itemCount: filteredSubscriptions.length,
                          itemBuilder: (context, index) {
                            final subscription = filteredSubscriptions[index];
                            return SubscriptionCard(
                              subscription: subscription,
                              displayCurrency: currency,
                            );
                          },
                        )
                      : ListView.builder(
                          itemCount: filteredSubscriptions.length + 1, // +1 for total card
                          itemBuilder: (context, index) {
                            if (index == filteredSubscriptions.length) {
                              // Total Card
                              return Container(
                                margin: const EdgeInsets.only(bottom: 16),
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
                                  children: [
                                    // Timeframe Toggle
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: ['Day', 'Week', 'Month', 'Year'].map((timeframe) {
                                        final isSelected = selectedTimeframe == timeframe;
                                        return GestureDetector(
                                          onTap: () => setState(() => selectedTimeframe = timeframe),
                                          child: Container(
                                            margin: const EdgeInsets.symmetric(horizontal: 4),
                                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                            decoration: BoxDecoration(
                                              color: isSelected ? Colors.blue : Colors.grey[100],
                                              borderRadius: BorderRadius.circular(20),
                                            ),
                                            child: Text(
                                              timeframe,
                                              style: TextStyle(
                                                color: isSelected ? Colors.white : Colors.grey[600],
                                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                              ),
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                    const SizedBox(height: 16),
                                    
                                    // Total Amount
                                    Text(
                                      'Total',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      MyCurrencyUtils.CurrencyUtils.formatCurrency(totalAmount, currency: currency),
                                      style: const TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }
                            
                            final subscription = filteredSubscriptions[index];
                            return SubscriptionCard(
                              subscription: subscription,
                              displayCurrency: currency,
                            );
                          },
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

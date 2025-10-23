import 'package:flutter/material.dart';
import '../models/subscription.dart';

class AddSubscriptionScreen extends StatefulWidget {
  final String defaultCurrency;
  const AddSubscriptionScreen({super.key, required this.defaultCurrency});

  @override
  State<AddSubscriptionScreen> createState() => _AddSubscriptionScreenState();
}

class _AddSubscriptionScreenState extends State<AddSubscriptionScreen> {
  final _formKey = GlobalKey<FormState>();

  String name = '';
  String logoUrl = '';
  double amount = 0.0;
  late String currency;
  DateTime nextRenewal = DateTime.now().add(const Duration(days: 30));
  SubscriptionStatus status = SubscriptionStatus.active;
  String category = 'General';

  @override
  void initState() {
    super.initState();
    currency = widget.defaultCurrency;
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: nextRenewal,
      firstDate: DateTime.now().subtract(const Duration(days: 0)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (picked != null) setState(() => nextRenewal = picked);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    final created = Subscription(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      logoUrl: logoUrl,
      amount: amount,
      currency: currency,
      nextRenewal: nextRenewal,
      status: status,
      category: category,
      daysUntilRenewal: nextRenewal.difference(DateTime.now()).inDays,
    );
    Navigator.of(context).pop(created);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Subscription')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                onSaved: (v) => name = v!.trim(),
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Logo URL (optional)'),
                onSaved: (v) => logoUrl = v?.trim() ?? '',
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Amount'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  final parsed = double.tryParse(v ?? '');
                  if (parsed == null || parsed < 0) return 'Enter a valid amount';
                  return null;
                },
                onSaved: (v) => amount = double.parse(v!),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: currency,
                items: const [
                  DropdownMenuItem(value: 'USD', child: Text('USD')),
                  DropdownMenuItem(value: 'EUR', child: Text('EUR')),
                  DropdownMenuItem(value: 'GBP', child: Text('GBP')),
                  DropdownMenuItem(value: 'JPY', child: Text('JPY')),
                  DropdownMenuItem(value: 'CAD', child: Text('CAD')),
                  DropdownMenuItem(value: 'AUD', child: Text('AUD')),
                  DropdownMenuItem(value: 'VND', child: Text('VND')),
                ],
                onChanged: (v) => setState(() => currency = v ?? 'USD'),
                decoration: const InputDecoration(labelText: 'Currency'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<SubscriptionStatus>(
                value: status,
                items: const [
                  DropdownMenuItem(value: SubscriptionStatus.active, child: Text('Active')),
                  DropdownMenuItem(value: SubscriptionStatus.cancelled, child: Text('Cancelled')),
                  DropdownMenuItem(value: SubscriptionStatus.trial, child: Text('Trial')),
                  DropdownMenuItem(value: SubscriptionStatus.overdue, child: Text('Overdue')),
                ],
                onChanged: (v) => setState(() => status = v ?? SubscriptionStatus.active),
                decoration: const InputDecoration(labelText: 'Status'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Category'),
                onSaved: (v) => category = (v?.trim().isEmpty ?? true) ? 'General' : v!.trim(),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text('Next renewal: ${nextRenewal.toLocal().toString().split(' ').first}'),
                  ),
                  TextButton(
                    onPressed: _pickDate,
                    child: const Text('Pick date'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text('Save', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

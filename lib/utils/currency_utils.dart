import 'package:intl/intl.dart';

class CurrencyUtils {
  static const String defaultCurrency = 'USD';
  static const String defaultLocale = 'en_US';
  
  // Currency conversion rates (in a real app, these would come from an API)
  static const Map<String, double> conversionRates = {
    'USD': 1.0,
    'EUR': 0.85,
    'GBP': 0.73,
    'JPY': 110.0,
    'CAD': 1.25,
    'AUD': 1.35,
    // Approximate VND per USD rate (1 USD ≈ 25,000 VND)
    // We keep rates relative to USD, so VND is a large number
    'VND': 25000.0,
  };

  static String formatCurrency(double amount, {String? currency}) {
    final currencyCode = currency ?? defaultCurrency;
    final formatter = NumberFormat.currency(
      locale: defaultLocale,
      symbol: _getCurrencySymbol(currencyCode),
      // VND typically has 0 fractional digits
      decimalDigits: currencyCode == 'VND' ? 0 : 2,
    );
    return formatter.format(amount);
  }

  static String _getCurrencySymbol(String currencyCode) {
    switch (currencyCode) {
      case 'USD':
        return '\$';
      case 'EUR':
        return '€';
      case 'GBP':
        return '£';
      case 'JPY':
        return '¥';
      case 'CAD':
        return 'C\$';
      case 'AUD':
        return 'A\$';
      case 'VND':
        return '₫';
      default:
        return '\$';
    }
  }

  static double convertCurrency(double amount, String fromCurrency, String toCurrency) {
    if (fromCurrency == toCurrency) return amount;
    
    final fromRate = conversionRates[fromCurrency] ?? 1.0;
    final toRate = conversionRates[toCurrency] ?? 1.0;
    
    // Convert to USD first, then to target currency
    final usdAmount = amount / fromRate;
    return usdAmount * toRate;
  }

  static String getCurrencyName(String currencyCode) {
    switch (currencyCode) {
      case 'USD':
        return 'US Dollar';
      case 'EUR':
        return 'Euro';
      case 'GBP':
        return 'British Pound';
      case 'JPY':
        return 'Japanese Yen';
      case 'CAD':
        return 'Canadian Dollar';
      case 'AUD':
        return 'Australian Dollar';
      case 'VND':
        return 'Vietnamese Dong';
      default:
        return 'US Dollar';
    }
  }

  static List<String> getSupportedCurrencies() {
    return conversionRates.keys.toList();
  }
}

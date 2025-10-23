# My Payment - Subscription Management App

A Flutter app for managing subscriptions with currency support and insights.

## Features

- **Multi-Currency Support**: View and manage subscriptions in different currencies
- **Insights Dashboard**: Visual charts showing spending patterns and category breakdowns
- **Subscription Management**: Track active, cancelled, and trial subscriptions
- **Smart Recommendations**: Get notified about overdue payments and other insights
- **Modern UI**: Clean, card-based design matching the provided mockup

## Screens

1. **Insights Screen**: 
   - Spending trends chart
   - Category breakdown with donut chart
   - Subscription overview statistics
   - Smart recommendations

2. **Subscriptions Screen**:
   - List of all subscriptions
   - Search and filter functionality
   - Currency conversion
   - Total spending calculation

3. **Calendar Screen**: (Placeholder for future implementation)

4. **Settings Screen**:
   - Currency selection
   - App preferences

## Currency Management

The app supports multiple currencies with real-time conversion:
- USD (US Dollar)
- EUR (Euro)
- GBP (British Pound)
- JPY (Japanese Yen)
- CAD (Canadian Dollar)
- AUD (Australian Dollar)

## Getting Started

1. Install Flutter dependencies:
   ```bash
   flutter pub get
   ```

2. Run the app:
   ```bash
   flutter run
   ```

## Dependencies

- `fl_chart`: For creating charts and graphs
- `google_fonts`: For typography
- `intl`: For currency formatting
- `currency_picker`: For currency selection
- `http`: For API calls (future use)

## Project Structure

```
lib/
├── main.dart
├── models/
│   ├── subscription.dart
│   └── insight_data.dart
├── screens/
│   ├── home_screen.dart
│   ├── insights_screen.dart
│   ├── subscriptions_screen.dart
│   ├── calendar_screen.dart
│   └── settings_screen.dart
├── widgets/
│   ├── subscription_card.dart
│   ├── insights_chart.dart
│   ├── category_breakdown.dart
│   ├── subscription_overview.dart
│   └── smart_recommendations.dart
└── utils/
    └── currency_utils.dart
```

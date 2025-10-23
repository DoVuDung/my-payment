import 'package:flutter/material.dart';

class AppState {
  final ValueNotifier<String> currencyCode;

  AppState({required String initialCurrency}) : currencyCode = ValueNotifier<String>(initialCurrency);
}

class AppStateScope extends InheritedWidget {
  final AppState state;

  const AppStateScope({super.key, required this.state, required super.child});

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in widget tree');
    return scope!.state;
  }

  @override
  bool updateShouldNotify(covariant AppStateScope oldWidget) {
    return oldWidget.state != state;
  }
}


import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';
import 'state/app_state.dart';

void main() {
  runApp(const MyPaymentApp());
}

class MyPaymentApp extends StatelessWidget {
  const MyPaymentApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppState(initialCurrency: 'USD');
    return AppStateScope(
      state: appState,
      child: MaterialApp(
        title: 'My Payment',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          textTheme: GoogleFonts.interTextTheme(),
          scaffoldBackgroundColor: const Color(0xFFF8F9FA),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            titleTextStyle: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}

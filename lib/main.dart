import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'pages/balance_inquiry/balance_pin_page.dart';
import 'pages/balance_inquiry/balance_confirm_page.dart';
import 'pages/balance_inquiry/balance_biometric_page.dart';
import 'pages/balance_inquiry/balance_result_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, __) => const BalancePinPage()),
        GoRoute(
            path: '/confirm', builder: (_, __) => const BalanceConfirmPage()),
        GoRoute(
            path: '/biometric',
            builder: (_, __) => const BalanceBiometricPage()),
        GoRoute(path: '/result', builder: (_, __) => const BalanceResultPage()),
      ],
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:secure_mobile_wallet/pages/balance_inquiry/balance_services/tts_service.dart';
import 'package:secure_mobile_wallet/pages/balance_inquiry/balance_widgets/balance_card.dart';
import 'package:go_router/go_router.dart';

class BalanceConfirmPage extends StatelessWidget {
  const BalanceConfirmPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ttsService = TtsService();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
        title: const Text("Balance Inquiry"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            BalanceCard(
              child: Column(
                children: const [
                  Text("Balance"),
                  SizedBox(height: 16),
                  Text("********"),
                  Divider(),
                ],
              ),
            ),

            // PIN dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                4,
                (_) => Container(
                  margin: const EdgeInsets.all(6),
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(child: Text("*")),
                ),
              ),
            ),

            // Tap area
            GestureDetector(
              onTap: () async {
                await ttsService.speak("Request confirmed");
                context.go('/biometric');
              },
              child: Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text("Tap", style: TextStyle(fontSize: 28)),
                ),
              ),
            ),

            // Next button
            GestureDetector(
              onTap: () => context.go('/biometric'),
              child: Container(
                height: 56,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(child: Text("Next")),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

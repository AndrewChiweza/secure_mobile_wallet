import 'package:flutter/material.dart';
import 'package:secure_mobile_wallet/pages/balance_inquiry/balance_services/biometric_service.dart';
import 'package:secure_mobile_wallet/pages/balance_inquiry/balance_services/tts_service.dart';
import 'package:secure_mobile_wallet/pages/balance_inquiry/balance_widgets/balance_card.dart';
import 'package:go_router/go_router.dart';

class BalanceBiometricPage extends StatelessWidget {
  const BalanceBiometricPage({super.key});

  @override
  Widget build(BuildContext context) {
    final biometricService = BiometricService();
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
            GestureDetector(
              onTap: () async {
                await ttsService.speak("Touch the fingerprint sensor");

                final success = await biometricService.authenticate();

                if (success) {
                  await ttsService.speak("Authentication successful");
                  context.go('/result');
                } else {
                  await ttsService.speak("Authentication failed. Try again");
                }
              },
              child: CircleAvatar(
                radius: 60,
                backgroundColor: Colors.grey.shade200,
                child: const Icon(Icons.fingerprint, size: 60),
              ),
            ),
            const Text("Touch the fingerprint sensor"),
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.grey.shade200,
              child: const Icon(Icons.volume_up),
            ),
          ],
        ),
      ),
    );
  }
}

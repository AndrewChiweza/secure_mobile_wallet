import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:secure_mobile_wallet/pages/balance_inquiry/balance_services/tts_service.dart';
import 'package:secure_mobile_wallet/pages/balance_inquiry/balance_services/voice_service.dart';
import 'package:secure_mobile_wallet/pages/balance_inquiry/balance_widgets/balance_card.dart';
import 'package:go_router/go_router.dart';

class BalancePinPage extends StatelessWidget {
  const BalancePinPage({super.key});

  @override
  Widget build(BuildContext context) {
    final voiceService = VoiceService();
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
                  Text("Balance", style: TextStyle(fontSize: 18)),
                  SizedBox(height: 20),
                  Text(
                    "********",
                    style: TextStyle(letterSpacing: 4),
                  ),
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
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(child: Text("*")),
                ),
              ),
            ),

            // Mic button
            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.grey.shade200,
              child: IconButton(
                icon: const Icon(Icons.mic),
                onPressed: () async {
                  await ttsService.speak("Listening. Please say check balance");

                  final command = await voiceService.listen();

                  if (command != null &&
                      command.toLowerCase().contains("balance")) {
                    await ttsService.speak("Balance request received");
                    context.go('/confirm');
                  } else {
                    await ttsService.speak("Command not recognized. Try again");
                  }
                },
              ),
            ),

            // Confirmation dots
            Column(
              children: [
                const Text("Confirmation"),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _confirmDot(Colors.green),
                    _confirmDot(Colors.green),
                    _confirmDot(Colors.red),
                    _confirmDot(Colors.grey),
                  ],
                ),
              ],
            ),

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

  Widget _confirmDot(Color color) {
    return Container(
      margin: const EdgeInsets.all(6),
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color, width: 2),
      ),
      child: const Center(child: Text("*")),
    );
  }
}

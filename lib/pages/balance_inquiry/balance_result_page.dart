import 'package:flutter/material.dart';
import 'package:secure_mobile_wallet/pages/balance_inquiry/balance_services/tts_service.dart';
import 'package:secure_mobile_wallet/pages/balance_inquiry/balance_widgets/balance_card.dart';

class BalanceResultPage extends StatelessWidget {
  const BalanceResultPage({super.key});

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
                  Text(
                    "MWK 25,367.80",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Divider(),
                  Text("updated on [Date : Time]"),
                ],
              ),
            ),
            CircleAvatar(
              radius: 26,
              backgroundColor: Colors.grey.shade200,
              child: IconButton(
                icon: const Icon(Icons.volume_up),
                onPressed: () {
                  ttsService.speak(
                    "Your balance is twenty five thousand three hundred and sixty seven Malawi Kwacha",
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

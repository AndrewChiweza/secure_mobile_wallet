import 'package:speech_to_text/speech_to_text.dart';

class VoiceService {
  final SpeechToText _speech = SpeechToText();

  Future<String?> listen() async {
    bool available = await _speech.initialize();
    if (!available) return null;

    await _speech.listen(
      onResult: (result) {},
    );

    await Future.delayed(const Duration(seconds: 4));
    _speech.stop();

    return _speech.lastRecognizedWords;
  }
}

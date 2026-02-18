import 'package:local_auth/local_auth.dart';

class BiometricService {
  final LocalAuthentication _auth = LocalAuthentication();

  Future<bool> authenticate() async {
    return await _auth.authenticate(
      localizedReason: 'Authenticate to access balance',
      options: const AuthenticationOptions(
        biometricOnly: true,
      ),
    );
  }
}

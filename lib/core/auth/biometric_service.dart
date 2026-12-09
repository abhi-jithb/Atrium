import 'package:local_auth/local_auth.dart';

class BiometricService {
  BiometricService({LocalAuthentication? auth})
    : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  /// Checks whether the device supports local authentication.
  Future<bool> isDeviceSupported() async {
    return _auth.isDeviceSupported();
  }

  /// Checks whether the device has biometrics enrolled.
  Future<bool> hasBiometricsEnrolled() async {
    return _auth.getAvailableBiometrics().then(
      (biometrics) => biometrics.isNotEmpty,
    );
  }

  /// Authenticates using biometrics or device credentials.
  Future<bool> authenticate() async {
    return _auth.authenticate(
      localizedReason: 'Unlock Atrium to access your Personal Locker.',
      biometricOnly: false,
      persistAcrossBackgrounding: true,
    );
  }

  /// Stops an active authentication request.
  Future<bool> cancelAuthentication() {
    return _auth.stopAuthentication();
  }
}

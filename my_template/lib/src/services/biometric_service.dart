import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

abstract class BiometricService {
  Future<bool> canCheckBiometrics();

  Future<bool> authenticate();

  Future<List<BiometricType>> getBiometricTypes();
}

class BiometricServiceImpl implements BiometricService {
  const BiometricServiceImpl(this.localAuth);

  final LocalAuthentication localAuth;

  @override
  Future<bool> authenticate() async {
    try {
      return await localAuth.authenticate(
        localizedReason: 'Scan your face to authenticate',
        options: AuthenticationOptions(
          // biometricOnly: true,
        ),
      );
    } on PlatformException catch (e, _) {
      print(e);
      return false;
    } catch (e, _) {
      return false;
    }
  }

  @override
  Future<bool> canCheckBiometrics() async {
    try {
      return await localAuth.canCheckBiometrics &&
          await localAuth.isDeviceSupported();
    } on PlatformException catch (e, _) {
      return false;
    } catch (e, _) {
      return false;
    }
  }

  @override
  Future<List<BiometricType>> getBiometricTypes() async {
    try {
      return await localAuth.getAvailableBiometrics();
    } on PlatformException catch (e, _) {
      return [];
    } catch (e, _) {
      return [];
    }
  }
}

import 'dart:async';
import 'dart:convert';

import 'package:my_template/src/services/local_storage_service.dart';

abstract class UserStorageService {
  void saveToken(String token);

  void saveCookie(String cookie);
  void saveUserLoggedInEmail(String email);
  void saveUserLoggedInPassword(String password);

  void setLoggedIn(bool value);
  void setLoggingOut(
    bool value,
  ); // Needed to ensure that the webview does not return to login
  void saveDeviceToken(String token);


  String? getToken();
  String? getCookie();
  String? getDeviceToken();
  String? getUserLoggedInEmail();
  String? getUserLoggedInPassword();
  String? getSelectedBenefitId();
  bool getLoggedIn();
  bool getLoggingOut();


  String? getLanguage();
  void setLanguage(String language);

  void clearStorage();

  void saveEnableBiometric(bool enableBiometric);

  bool? getEnableBiometric();


  void skippedBiometric(bool value);

  bool? getSkippedBiometric();

}

class UserStorageServiceImpl implements UserStorageService {
  UserStorageServiceImpl(this._localStorageService) {
    _loggedInUserEmail = getUserLoggedInEmail() ?? '';
  }

  final LocalStorageService _localStorageService;

  late String _loggedInUserEmail;

  final defaultDeviceToken = 'd9708df38d23192e';
  final _tokenKey = '__token';
  final _deviceTokenKey = '__deviceToken';
  final _loggedInKey = '__loggedIn';
  final _loggingInKey = '__loggingIn';
  final _cookieKey = '__cookie';
  final _userEmail = '__userEmail';
  final _userFinishedBenefitsCallout = '__finishedBenefitsCallout';
  final _selectedBenefitId = '__selectedBenefitId';
  final _userPassword = '__userPassword';
  final _userData = '_userData';
  final _biometric = '__biometric';

  @override
  String? getSelectedBenefitId() {
    try {
      return _localStorageService.getPreference(
        key: '${_selectedBenefitId}__$_loggedInUserEmail',
      );
    } catch (e) {
      return null;
    }
  }


  @override
  String? getToken() {
    try {
      return _localStorageService.getPreference(key: _tokenKey);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> saveToken(String token) async {
    try {
      await _localStorageService.savePreference(key: _tokenKey, data: token);
    } catch (e) {
      return;
    }
  }

  @override
  Future<void> clearStorage() async {
    await _localStorageService.deleteAllPreference(
      keys: [
        _tokenKey,
        _loggedInKey,
        _loggingInKey,
        _cookieKey,
        _userEmail,
        '${_biometric}__$_loggedInUserEmail',
        _biometric,
      ],
    );
  }

  @override
  Future<void> setLoggedIn(bool value) async {
    try {
      await _localStorageService.savePreference(
        key: _loggedInKey,
        data: value ? 'True' : 'False',
      );
    } catch (e) {
      return;
    }
  }

  @override
  bool getLoggedIn() {
    try {
      final value = _localStorageService.getPreference(key: _loggedInKey);
      // ignore: avoid_bool_literals_in_conditional_expressions
      return (value == 'True') ? true : false;
    } catch (e) {
      return false;
    }
  }

  @override
  String? getDeviceToken() {
    try {
      return _localStorageService.getPreference(key: _deviceTokenKey) ??
          defaultDeviceToken;
    } catch (e) {
      return null;
    }
  }


  @override
  Future<void> saveDeviceToken(String token) async {
    try {
      await _localStorageService.savePreference(
        key: _deviceTokenKey,
        data: token,
      );
    } catch (e) {
      return;
    }
  }

  @override
  bool getLoggingOut() {
    try {
      final value = _localStorageService.getPreference(key: _loggingInKey);
      // ignore: avoid_bool_literals_in_conditional_expressions
      return value == 'True';
    } catch (e) {
      return false;
    }
  }

  @override
  Future<void> setLoggingOut(bool value) async {
    try {
      await _localStorageService.savePreference(
        key: _loggingInKey,
        data: value ? 'True' : 'False',
      );
    } catch (e) {
      return;
    }
  }

  @override
  Future<void> saveUserFinishedBenefitsCallout(bool finished) async {
    try {
      await _localStorageService.savePreference(
        key: '${_userFinishedBenefitsCallout}__$_loggedInUserEmail',
        data: finished ? 'True' : 'False',
      );
    } catch (e) {
      return;
    }
  }

  @override
  Future<void> saveCookie(String cookie) async {
    try {
      await _localStorageService.savePreference(
        key: _cookieKey,
        data: cookie,
      );
    } catch (e) {
      return;
    }
  }

  @override
  String? getCookie() {
    try {
      return _localStorageService.getPreference(key: _cookieKey);
    } catch (e) {
      return null;
    }
  }

  @override
  String? getUserLoggedInEmail() {
    try {
      return _localStorageService.getPreference(key: _userEmail) ?? '';
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> saveUserLoggedInEmail(String email) async {
    try {
      await _localStorageService.savePreference(
        key: _userEmail,
        data: email,
      );
      _loggedInUserEmail = email;
    } catch (e) {
      return;
    }
  }

  @override
  String? getLanguage() {
    try {
      return _localStorageService.getPreference(
        key: '__$_loggedInUserEmail',
      );
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> setLanguage(String language) async {
    try {
      await _localStorageService.savePreference(
        key: '__$_loggedInUserEmail',
        data: language,
      );
    } catch (e) {
      return;
    }
  }

  @override
  bool? getEnableBiometric() {
    try {
      final data = _localStorageService.getPreference(
        key: '${_biometric}__$_loggedInUserEmail',
      );
      final enabledBiometrics = json.decode(data ?? '') as bool;
      return enabledBiometrics;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<void> saveEnableBiometric(bool enableBiometric) async {
    try {
      await _localStorageService.savePreference(
        key: '${_biometric}__$_loggedInUserEmail',
        data: json.encode(enableBiometric),
      );
    } catch (e) {
      return;
    }
  }

  @override
  String? getUserLoggedInPassword() {
    try {
      return _localStorageService.getPreference(
            key: '${_userPassword}__$_loggedInUserEmail',
          ) ??
          '';
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> saveUserLoggedInPassword(String password) async {
    try {
      await _localStorageService.savePreference(
        key: '${_userPassword}__$_loggedInUserEmail',
        data: password,
      );
    } catch (e) {
      return;
    }
  }



  @override
  bool? getSkippedBiometric() {
    try {
      final value = _localStorageService.getPreference(
        key: "_skippedBiometricKey",
      );
      return value?.toLowerCase() == 'true';
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> skippedBiometric(bool value) async {
    try {
      await _localStorageService.savePreference(
        key: "_skippedBiometricKey",
        data: value ? 'true' : 'false',
      );
    } catch (e) {
      return;
    }
  }
}

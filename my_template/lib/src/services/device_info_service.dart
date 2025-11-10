import 'dart:io';
import 'package:android_id/android_id.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

/// The `DeviceInfoService` interface that
/// retrieves a device-specific identifier. It supports both Android
/// and iOS platforms and ensures the identifier contains only
/// alphanumeric characters. If an identifier cannot be retrieved,
/// a fallback UUID is generated.
/// Accepts an instance of [DeviceInfoPlugin] to access
/// device-specific information.
/// `sample usage within the project`
/// `final deviceId = await locator<DeviceInfoService>().deviceIdentifier;`
///
abstract class DeviceInfoService {
  /// Fetches a unique device identifier that is sanitized to contain only
  /// alphanumeric characters (letters and numbers).
  ///
  /// This method performs the following:
  /// - **Android**:
  ///   - Retrieves the Android unique ID using the `AndroidId` plugin.
  ///   - The ID is sanitized to remove any non-alphanumeric characters.
  /// - **iOS**:
  ///   - Fetches the device's `identifierForVendor` using the
  ///   `device_info_plus` plugin.
  ///   - If `identifierForVendor` is unavailable, attempts a
  ///   fallback using a segment of the `utsname.version` string.
  ///   - The ID is sanitized to remove any non-alphanumeric characters.
  /// - **Fallback**:
  ///   - If no valid identifier is available (empty or invalid),
  ///   generates a UUID using the `uuid` package and sanitizes it
  ///   to contain only alphanumeric characters.
  /// - **Error Handling**:
  ///   - Any errors during retrieval are caught and logged, and a
  ///    fallback UUID is returned.
  ///
  /// **Return Value**:
  /// - A string representing the device identifier, containing only
  ///   alphanumeric characters.
  /// - If no valid identifier can be determined, a UUID is returned instead.
  ///
  /// **Example Output**:
  /// - Valid Android/iOS Identifier: `abc123def456`
  /// - Fallback UUID: `123e4567e89b12d3a456426655440000`
  ///
  /// **Notes**:
  /// - This method ensures that the output identifier is always non-empty
  ///   and safe for use in contexts requiring alphanumeric-only identifiers.
  ///
  /// **Logs**:
  /// - Logs detailed iOS device information and any errors encountered
  ///   during execution.
  ///
  /// **Example Usage**:
  /// ```dart
  /// final deviceId = await deviceInfoService.deviceIdentifier;
  /// print('Device Identifier: $deviceId');
  /// ```
  ///
  /// **Dependencies**:
  /// - `AndroidId` for retrieving the Android unique ID.
  /// - `DeviceInfoPlugin` for accessing iOS-specific information.
  /// - `Uuid` for generating fallback UUIDs.
  ///
  Future<String> get deviceIdentifier;
}

class DeviceInfoServiceImpl implements DeviceInfoService {
  const DeviceInfoServiceImpl(this._deviceInfoPlugin);
  final DeviceInfoPlugin _deviceInfoPlugin;

  @override
  Future<String> get deviceIdentifier async {
    try {
      var identifier = '';
      if (Platform.isAndroid) {
        final androidIdPlugin = AndroidId();
        final androidUniqueId = await androidIdPlugin.getId();
        identifier = androidUniqueId ?? '';
      } else if (Platform.isIOS) {
        final iosInfo = await _deviceInfoPlugin.iosInfo;
        debugPrint('iOS Info: ${iosInfo.data}');
        identifier = iosInfo.identifierForVendor ??
            iosInfo.utsname.version.split('root:').last;
      }

      // Filter identifier to only contain letters and numbers
      final filteredIdentifier = identifier;

      // If no valid identifier exists, generate a fallback UUID
      if (filteredIdentifier.isEmpty) {
        identifier = Uuid().v4();
      }

      return identifier.replaceAll(RegExp('[^a-zA-Z0-9]'), '');
    } catch (e) {
      debugPrint('Error fetching device identifier: $e');
      // Generate fallback UUID if an exception occurs
      final uuid = Uuid().v4();
      return uuid.replaceAll(RegExp('[^a-zA-Z0-9]'), '');
    }
  }
}

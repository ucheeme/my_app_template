part of 'locator.dart';

void _initServices() {
  locator
    ..registerLazySingleton<LocationService>(
      LocationServiceImpl.new,
    )
    ..registerLazySingleton<UserStorageService>(
      () => UserStorageServiceImpl(locator<LocalStorageService>()),
    )
    ..registerLazySingleton<DeviceInfoService>(
      () => DeviceInfoServiceImpl(DeviceInfoPlugin()),
    )
    ..registerLazySingleton<BiometricService>(
      () => BiometricServiceImpl(
        locator(),
      ),
    )
    ..registerLazySingleton<LocalStorageService>(
      LocalStorageServiceImpl.new,
    )
    ..registerLazySingleton<NotificationService>(
      NotificationService.new,
    );
}

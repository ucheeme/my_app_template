part of 'locator.dart';

void _initExternal() {
  if (locator.isRegistered<Dio>()) {
    return;
  }
  locator
    ..registerLazySingleton<Dio>(
      () => Dio(
        BaseOptions(
          contentType: 'application/json',
          connectTimeout: const Duration(seconds: 40),
          // baseUrl: AppEnv.apiBaseURL,
        ),
      )..interceptors.addAll(
          [
            LoggingInterceptor(
              logger: locator<Logger>(),
              storageService: locator(),
            ),
            TokenInterceptor(
              storageService: locator<UserStorageService>(),
            ),
            DataParserInterceptor(),
            // CurlInterceptor(),
            // if (AppEnv.apiOverride) StubInterceptor(),
          ],
        ),
    )
    ..registerLazySingleton(LocalAuthentication.new)
    ..registerLazySingleton<Logger>(
      Logger.new,
    );
}

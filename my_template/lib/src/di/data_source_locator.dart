part of 'locator.dart';

void _initDataSource() {
  locator
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(
        locator(),
      ),
    );
}

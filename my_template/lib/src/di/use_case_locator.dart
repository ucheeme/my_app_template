part of 'locator.dart';

void _initUseCaseLocator() {
  locator
    .registerLazySingleton<LoginUseCase>(() => LoginUseCase(locator()));
}

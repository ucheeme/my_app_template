import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:local_auth/local_auth.dart';
import 'package:logger/logger.dart';
import 'package:my_template/src/core/network/interceptors/dio_interceptors.dart';
import 'package:my_template/src/features/auth/data/client/auth_client.dart';
import 'package:my_template/src/features/auth/data/datasourse/auth_remote_data_source_impl.dart';
import 'package:my_template/src/features/auth/domain/repository/auth_repository.dart';
import 'package:my_template/src/features/auth/domain/usecase/login_use_case.dart';
import 'package:my_template/src/services/biometric_service.dart';
import 'package:my_template/src/services/device_info_service.dart';
import 'package:my_template/src/services/local_storage_service.dart';
import 'package:my_template/src/services/location_service.dart';
import 'package:my_template/src/services/notification_service.dart';
import 'package:my_template/src/services/user_storage_service.dart';

import '../features/auth/data/repository/auth_repository_impl.dart';

part 'client_locator.dart';
part 'data_source_locator.dart';
part 'external_locator.dart';
part 'repository_locator.dart';
part 'service_locator.dart';
part 'use_case_locator.dart';

final locator = GetIt.instance;

Future<void> initLocator() async {
  _initExternal();
  _initClients();
  _initDataSource();
  await _initRepositoryLocator();
  _initUseCaseLocator();
  _initServices();
}

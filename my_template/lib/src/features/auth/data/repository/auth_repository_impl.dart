

import 'package:my_template/src/core/constants/either_to.dart' as e;
import 'package:my_template/src/core/extentions/repository_extension.dart';
import 'package:my_template/src/core/util/either.dart';
import 'package:my_template/src/core/util/failure.dart';
import 'package:my_template/src/core/util/result.dart';
import 'package:my_template/src/features/auth/data/datasourse/auth_remote_data_source_impl.dart';
import 'package:my_template/src/features/auth/data/models/login/login_request.dart';
import 'package:my_template/src/features/auth/data/models/login/login_response.dart';
import 'package:my_template/src/features/auth/domain/repository/auth_repository.dart';
import 'package:my_template/src/services/user_storage_service.dart';

class AuthRepositoryImpl extends AuthRepository {
  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.storageService,
  });

  final AuthRemoteDataSource remoteDataSource;
  final UserStorageService storageService;

  @override
  Future<Result<LoginResponse>> login({required LoginRequest request}) async => e.eitherToResult(
        (await remoteDataSource.login(request: request).makeRequest(
          onSuccess: (response) {
            if (response.data?.token != null) {
              storageService.saveToken(response.data!.token!);
              storageService.saveDeviceToken(response.data!.token!);
            }
          },
        )) as Either<Failure, LoginResponse>,
      );

}

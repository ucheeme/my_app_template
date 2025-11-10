import 'package:my_template/src/core/util/result.dart';
import 'package:my_template/src/core/util/use_case.dart';
import 'package:my_template/src/features/auth/data/models/login/login_request.dart';
import 'package:my_template/src/features/auth/data/models/login/login_response.dart';
import 'package:my_template/src/features/auth/domain/repository/auth_repository.dart';

class LoginUseCase with UseCase<LoginRequest, LoginResponse> {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  @override
  Future<Result<LoginResponse>> call(
    LoginRequest parameters,
  ) =>
      _repository.login(request: parameters);
}

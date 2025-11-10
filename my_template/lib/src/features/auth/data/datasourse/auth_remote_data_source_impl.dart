import 'package:my_template/src/features/auth/data/client/auth_client.dart';
import 'package:my_template/src/features/auth/data/models/login/login_request.dart';
import 'package:my_template/src/features/auth/data/models/login/login_response.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponse> login({
    required LoginRequest request,
  });

}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthClient _authClient;

  AuthRemoteDataSourceImpl(this._authClient);

  @override
  Future<LoginResponse> login({
    required LoginRequest request,
  }) =>
      _authClient.login(request: request.toJson());
}

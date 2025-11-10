import 'package:my_template/src/core/util/result.dart';
import 'package:my_template/src/features/auth/data/models/login/login_request.dart';
import 'package:my_template/src/features/auth/data/models/login/login_response.dart';
import 'package:retrofit/http.dart';

abstract class AuthRepository {
  Future<Result<LoginResponse>> login({
    @Body() required LoginRequest request,
  });

}

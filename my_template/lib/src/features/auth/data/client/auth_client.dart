import 'dart:io';

import 'package:dio/dio.dart' hide Headers;
import 'package:my_template/src/core/network/api_endpoint.dart';
import 'package:my_template/src/features/auth/data/models/login/login_response.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_client.g.dart';

@RestApi()
abstract class AuthClient {
  factory AuthClient(Dio dio, {String? baseUrl}) = _AuthClient;

  @POST(AppApiEndpoint.login)
  Future<LoginResponse> login({
    @Body() required Map<String, dynamic> request,
  });

  @POST(AppApiEndpoint.googleAuth)
  Future<LoginResponse> googleAuth({
    @Body() required Map<String, dynamic> request,
  });

}

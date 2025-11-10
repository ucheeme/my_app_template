// ignore_for_file: lines_longer_than_80_chars

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:my_template/src/core/network/api_endpoint.dart';
import 'package:my_template/src/core/network/app_env.dart';
import 'package:my_template/src/services/user_storage_service.dart';

class LoggingInterceptor extends Interceptor {
  LoggingInterceptor({
    this.logger,
    required this.storageService,
  });

  final Logger? logger;
  final UserStorageService storageService;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    logger?.i('REQUEST[${options.method}] => URL: ${options.uri}\n'
        'REQUEST DATA => ${options.data}\n'
        'Headers: ${options.headers}');
        
    options.baseUrl = AppEnv.apiBaseURL;
    // final deviceId = await locator<DeviceInfoService>().deviceIdentifier;
    //   if(options.path.contains(AppApiEndpoint.userProfile)){
    //     options.headers.addAll({
    //
    //     });
    //   }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    logger?.i(
      'RESPONSE[${response.statusCode}] =>'
      ' PATH:${response.requestOptions.path}\n'
      'RESPONSE DATA: ${response.data}',
    );

    super.onResponse(response, handler);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    logger?.e('ERROR[${err.requestOptions.uri}]\n'
        'ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}\n'
        'ERROR[${err.response?.data}]');

    super.onError(err, handler);
  }
}

class TokenInterceptor extends Interceptor {
  TokenInterceptor({required this.storageService});

  final UserStorageService storageService;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final accessToken = storageService.getToken();
    final endPointsThatRequireAuthHeader = [
      AppApiEndpoint.signUpWithEmail,
      AppApiEndpoint.login,
      AppApiEndpoint.resendOtp,
      AppApiEndpoint.verifyOtp,
    ];

    if (accessToken != null &&
        !endPointsThatRequireAuthHeader.contains(options.path)) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (response.data is Map) {
      final data = response.data as Map;
      if (data['data'] != null && (data['data'] as Map)['response'] is Map) {
        final response = (data['data'] as Map)['response'] as Map;
        if (response['token'] is Map &&
            (response['token'] as Map)['access_token'] != null) {
          storageService.saveToken((response['token'] as Map)['access_token']);
        }
      }
    }
    super.onResponse(response, handler);
  }
}

class DataParserInterceptor extends Interceptor {
  DataParserInterceptor();

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    late Response<dynamic> modifiedResponse;
    try {
      // final data = (response.data as Map<String, dynamic>)['data'];
      modifiedResponse = Response<dynamic>(
        requestOptions: response.requestOptions,
        data: response.data,
        statusCode: response.statusCode,
        extra: response.extra,
        headers: response.headers,
        isRedirect: response.isRedirect,
        redirects: response.redirects,
        statusMessage: response.statusMessage,
      );
    } catch (e) {
      modifiedResponse = response;
    }

    super.onResponse(modifiedResponse, handler);
  }
}

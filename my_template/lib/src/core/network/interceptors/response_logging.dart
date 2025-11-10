// ignore_for_file: strict_raw_type
import 'package:dio/dio.dart';
import 'package:my_template/src/core/helpers/logging_helper.dart';

class ResponseLoggingInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    logInfo({
      'type': 'Request--->',
      'url': options.uri.toString(),
      'method': options.method,
      'payload': options.data.toString(),
    });
    handler.next(options);
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    logInfo({
      'type': 'Response<---',
      'httpCode': response.statusCode,
      'url': response.realUri.toString(),
      'response': response.data,
    });

    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    logError(err, null);
    handler.next(err);
  }
}

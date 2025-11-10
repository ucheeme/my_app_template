import 'package:dio/dio.dart';

extension ErrorHandler on Exception {
  String? get errorMessage {
    try {
      final error = this as DioException;
      final backendError = error.response?.data as Map?;
      final backendMessageTitle =
          ((backendError?['fault'] as Map?)?['title'] as String?) ??
              "Oop's";

      final message = (backendError?['message'] as String?);
      //   ((((backendError?['fault']
      // as Map<String, dynamic>?)?['errors'] as List?)
      //     ?.first as Map?)?['title'] as String?) ??
      //     (backendError?['message'] as String?);

      final messageToReturn =
          message?.toLowerCase().contains('failed host lookup') ?? false
              ? 'Please check your internet connection and try again'
              : message;
      return '$backendMessageTitle-$messageToReturn';
    } catch (e) {
      return 'Unknown Error-Something went wrong. Please try again.';
    }
  }
}

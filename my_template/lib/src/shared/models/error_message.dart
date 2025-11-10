class ErrorMessage {
  ErrorMessage({
    required this.title,
    required this.description,
  });

  final String title;
  final String description;
}

class ErrorMessages {
  // This map stores status codes as keys and ErrorMessage objects as values
  static final Map<String, ErrorMessage> _messages = {
    '0000': ErrorMessage(
      title: 'Connection Error',
      description: 'This is a connection error',
    ),
  };

  static ErrorMessage getErrorMessage(String statusCode) =>
      _messages[statusCode] ??
      ErrorMessage(
        title: 'Unknown Error',
        description: 'An unknown error occurred. Please try again later.',
      );
}

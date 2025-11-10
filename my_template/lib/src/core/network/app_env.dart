import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppEnv {
  // APIs
  static String get apiBaseURL => dotenv.env['BASE_URL'] ?? '';
  static String get socketBaseURL => dotenv.env['SOCKET_URL'] ?? '';
  static String get geminiKey => dotenv.env['GEMINI_KEY'] ?? '';

  // Development
  static String get debug => dotenv.env['DEBUG'] ?? '';
  static String get bypassLogin => dotenv.env['BYPASS_LOGIN'] ?? '';
  static String? get testEmail => dotenv.env['TEST_EMAIL'];
  static String? get testPassword => dotenv.env['TEST_PASSWORD'];
}

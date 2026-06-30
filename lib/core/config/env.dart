import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract final class Env {
  static String get baseUrl => dotenv.env['BASE_URL'] ?? '';
  static String get apiToken => dotenv.env['API_TOKEN'] ?? '';
}

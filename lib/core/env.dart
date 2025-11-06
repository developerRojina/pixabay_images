import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static String get pixabayApiKey => dotenv.env['PIXABAY_API_KEY'] ?? '';
}

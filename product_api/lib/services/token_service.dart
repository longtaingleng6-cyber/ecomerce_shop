import 'dart:convert';
import 'dart:math';

class TokenService {
  final Random _random = Random.secure();

  String generate() {
    final bytes = List<int>.generate(32, (_) => _random.nextInt(256));
    return base64UrlEncode(bytes).replaceAll('=', '');
  }
}
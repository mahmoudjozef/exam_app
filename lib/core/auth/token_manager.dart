import 'package:injectable/injectable.dart';

@lazySingleton
class TokenManager {
  String? _currentToken;

  String? readCurrentToken() {
    return _currentToken;
  }

  void saveCurrentToken(String? token) {
    _currentToken = token;
  }

  void clearCurrentToken() {
    _currentToken = null;
  }

  bool hasActiveToken() {
    return _currentToken != null && _currentToken!.isNotEmpty;
  }
}
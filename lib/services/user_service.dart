import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:therayu_user/utils/constants.dart';

class UserService {
  static const String userBaseUrl = "${AppConstant.baseUserUrl}/api/user";
  final FlutterSecureStorage storage = FlutterSecureStorage();
  final Duration requestTimeoutDuration = const Duration(seconds: 5);

  http.Response Function() get timeoutMessage => () {
    return http.Response(
      'Request timed out after ${requestTimeoutDuration.inSeconds} seconds',
      408,
    );
  };

  // Headers
  Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // Get headers with authorization
  Future<Map<String, String>> headersWithToken() async {
    final token = await storage.read(key: "accessToken");
    return {...headers, 'Authorization': 'Bearer $token'};
  }

  Future<bool> isTokenValid() async {
    String? tokenExpiry = await storage.read(key: 'expiresIn');
    // if token is valid
    if (tokenExpiry != null) {
      if (DateTime.parse(
        tokenExpiry,
      ).isAfter(DateTime.now().add(Duration(minutes: 1)))) {
        debugPrint("token is valid");
        return true;
      }
    }
    return false;
  }
}

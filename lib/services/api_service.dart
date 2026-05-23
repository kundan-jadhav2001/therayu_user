import 'dart:convert';
import 'dart:io';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:therayu_user/models/create_user_profile.dart';
import 'package:therayu_user/utils/constants.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, [this.statusCode]);

  @override
  String toString() => 'ApiException: $message (Status: $statusCode)';
}

class ApiService {
  final FlutterSecureStorage storage = FlutterSecureStorage();
  static const Duration _timeout = Duration(seconds: 10);

  //helpers

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // Get headers with authorization
  Future<Map<String, String>> headersWithToken() async {
    final token = await storage.read(key: "accessToken");
    return {..._headers, 'Authorization': 'Bearer $token'};
  }

  Future<Map<String, dynamic>> _handleResponse(http.Response response) async {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) {
        return {};
      }
      debugPrint(
        "${response.statusCode.toString()} : ${response.body.toString()}",
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      String errorMessage;
      try {
        final errorBody = jsonDecode(response.body);
        errorMessage =
            errorBody['message'] ?? errorBody['error'] ?? 'Unknown error';
      } catch (_) {
        errorMessage = response.body.isNotEmpty
            ? response.body
            : 'Unknown error';
      }
      throw ApiException(errorMessage, response.statusCode);
    }
  }

  // ========== API ENDPOINTS ==========

  /// Create a new patient profile
  Future<http.Response> createPatientProfile(
    UserProfileData profileData,
  ) async {
    try {
      debugPrint("Profile data = \n \t${profileData.toString()}");
      final response = await http
          .post(
            Uri.parse('${AppConstant.baseUserUrl}/api/user/create-profile'),
            headers: await headersWithToken(),
            body: jsonEncode(profileData.toJson()),
          )
          .timeout(_timeout);
      debugPrint(
        "response from create patient profile ${response.statusCode} , ${response.body}",
      );

      return response;
    } on SocketException {
      throw ApiException('No internet connection. Please check your network.');
    } on http.ClientException {
      throw ApiException('Failed to connect to server. Please try again.');
    }
  }

  /// Update existing patient profile
  Future<Map<String, dynamic>> updatePatientProfile(
    int userId,
    UserProfileData profileData,
  ) async {
    try {
      final response = await http
          .put(
            Uri.parse(
              '${AppConstant.baseUserUrl}/api/user/patient-profile/$userId',
            ),
            headers: _headers,
            body: jsonEncode(profileData.toJson()),
          )
          .timeout(_timeout);

      return await _handleResponse(response);
    } on SocketException {
      throw ApiException('No internet connection. Please check your network.');
    } on http.ClientException {
      throw ApiException('Failed to connect to server. Please try again.');
    }
  }

  /// Get user profile by ID
  Future<Map<String, dynamic>> getUserProfile(int userId) async {
    try {
      final response = await http
          .get(
            Uri.parse('${AppConstant.baseUserUrl}/api/user/$userId'),
            headers: _headers,
          )
          .timeout(_timeout);

      return await _handleResponse(response);
    } on SocketException {
      throw ApiException('No internet connection. Please check your network.');
    } on http.ClientException {
      throw ApiException('Failed to connect to server. Please try again.');
    }
  }

  /// Health check endpoint (optional - for testing connectivity)
  Future<bool> checkConnection() async {
    try {
      final response = await http
          .get(Uri.parse('${AppConstant.baseUserUrl}/api/actuator/health'))
          .timeout(const Duration(seconds: 5));
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}

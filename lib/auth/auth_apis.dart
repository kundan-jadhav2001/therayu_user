import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:therayu_user/utils/constants.dart';

class AuthApis {
  final FlutterSecureStorage storage = const FlutterSecureStorage();
  final Duration requestTimeoutDuration = const Duration(seconds: 10);

  // Default role
  final String defaultRole = "USER"; // PATIENT, DOCTOR, INSTRUCTOR

  // Check internet connectivity
  Future<bool> isConnectedToInternet({required BuildContext context}) async {
    final connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.none)) {
      debugPrint('No internet connection');
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("No internet connection")));
      }
      return false;
    }
    debugPrint('Connected to internet');
    return true;
  }

  // Request OTP
  Future<void> requestOTP({
    required String mobile,
    required String purpose,
    required BuildContext context,
    required VoidCallback onSuccess,
  }) async {
    if (!await isConnectedToInternet(context: context)) return;

    // Get role from storage or use default
    String? role = await storage.read(key: 'role') ?? defaultRole;

    final Map<String, String> body = {
      "mobile": mobile,
      "purpose": purpose.toUpperCase(), // SIGNIN or SIGNUP
      "role": role.toUpperCase(),
    };

    final jsonBody = json.encode(body);
    debugPrint(
      "---Calling ${AppConstant.baseAdminUrl}}/admin/auth/request-otp",
    );
    debugPrint("---Request body: $jsonBody");

    try {
      final http.Response response = await http
          .post(
            Uri.parse('${AppConstant.baseAdminUrl}/admin/auth/request-otp'),
            headers: {'Content-Type': 'application/json'},
            body: jsonBody,
          )
          .timeout(
            requestTimeoutDuration,
            onTimeout: () => http.Response(
              'Request timed out after ${requestTimeoutDuration.inSeconds} seconds',
              408,
            ),
          );

      debugPrint("---Response: ${response.statusCode}");
      debugPrint("---Response body: ${response.body}");

      if (!context.mounted) return;

      if (response.statusCode == 200) {
        _showSnackBar(
          context: context,
          message: "OTP sent successfully! Use: 123456 (Test OTP)",
          isSuccess: true,
        );
        onSuccess();
      } else {
        // Parse error message from backend
        String errorMessage = "Failed to send OTP";
        try {
          final errorBody = response.body;
          if (errorBody.isNotEmpty) {
            errorMessage = errorBody;
          }
        } catch (e) {
          debugPrint("Error parsing error response: $e");
        }

        _showSnackBar(
          context: context,
          message: errorMessage,
          isSuccess: false,
        );
      }
    } catch (e) {
      debugPrint("---Error requesting OTP: $e");
      if (context.mounted) {
        _showSnackBar(
          context: context,
          message: "Network error. Please check your connection.",
          isSuccess: false,
        );
      }
    }
  }

  // Sign Up
  Future<void> signUp({
    required String mobile,
    required String otp,
    required BuildContext context,
    String email = "",
  }) async {
    if (!await isConnectedToInternet(context: context)) return;

    // Get role from storage or use default
    String? role = await storage.read(key: 'role') ?? defaultRole;

    final Map<String, String> body = {
      "mobile": mobile,
      "email": email,
      "otp": otp,
      "role": role.toUpperCase(),
    };

    final jsonBody = json.encode(body);
    debugPrint("---Calling ${AppConstant.baseAdminUrl}/admin/auth/signup");
    debugPrint("---Request body: $jsonBody");

    try {
      final http.Response response = await http
          .post(
            Uri.parse('${AppConstant.baseAdminUrl}/admin/auth/signup'),
            headers: {'Content-Type': 'application/json'},
            body: jsonBody,
          )
          .timeout(
            requestTimeoutDuration,
            onTimeout: () => http.Response(
              'Request timed out after ${requestTimeoutDuration.inSeconds} seconds',
              408,
            ),
          );

      debugPrint("📥 Response: ${response.statusCode}");
      debugPrint("📄 Response body: ${response.body}");

      if (!context.mounted) return;

      if (response.statusCode == 200) {
        final decodedBody = json.decode(response.body);

        await storage.write(
          key: 'accessToken',
          value: decodedBody['accessToken'],
        );

        await storage.write(
          key: 'expiresIn',
          value: DateTime.now()
              .add(Duration(seconds: decodedBody['expiresIn'] ?? 3600))
              .toIso8601String(),
        );
        await storage.write(
          key: 'refreshToken',
          value: decodedBody['refreshToken'],
        );
        await storage.write(key: 'role', value: decodedBody['role'] ?? role);
        await storage.write(key: 'mobile', value: mobile);

        _showSnackBar(
          context: context,
          message: "Registration successful!",
          isSuccess: true,
        );

        // Redirect to create account page
        await Future.delayed(const Duration(seconds: 1));
        if (context.mounted) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/',
            (Route<dynamic> route) => false,
          );
        }
      } else {
        // Parse error message from backend
        String errorMessage = "Registration failed";
        try {
          final errorBody = response.body;
          if (errorBody.isNotEmpty) {
            errorMessage = errorBody;
          }
        } catch (e) {
          debugPrint("Error parsing error response: $e");
        }

        _showSnackBar(
          context: context,
          message: errorMessage,
          isSuccess: false,
        );
      }
    } catch (e) {
      debugPrint("---Error during signup: $e");
      if (context.mounted) {
        _showSnackBar(
          context: context,
          message: "Network error. Please try again.",
          isSuccess: false,
        );
      }
    }
  }

  // Sign In
  Future<void> signIn({
    required String mobile,
    required String otp,
    required BuildContext context,
  }) async {
    if (!await isConnectedToInternet(context: context)) return;

    // Get role from storage or use default
    String? role = await storage.read(key: 'role') ?? defaultRole;

    final Map<String, String> body = {
      "mobile": mobile,
      "otp": otp,
      "role": role.toUpperCase(),
    };

    final jsonBody = json.encode(body);
    debugPrint("---Calling ${AppConstant.baseAdminUrl}/admin/auth/signin");
    debugPrint("---Request body: $jsonBody");

    try {
      final http.Response response = await http
          .post(
            Uri.parse('${AppConstant.baseAdminUrl}/admin/auth/signin'),
            headers: {'Content-Type': 'application/json'},
            body: jsonBody,
          )
          .timeout(
            requestTimeoutDuration,
            onTimeout: () => http.Response(
              'Request timed out after ${requestTimeoutDuration.inSeconds} seconds',
              408,
            ),
          );

      debugPrint("---Response: ${response.statusCode}");
      debugPrint("---Response body: ${response.body}");

      if (!context.mounted) return;

      if (response.statusCode == 200) {
        final decodedBody = json.decode(response.body);

        // Store tokens based on your backend's AuthResponse structure
        await storage.write(
          key: 'accessToken',
          value: decodedBody['accessToken'],
        );
        await storage.write(
          key: 'expiresIn',
          value: DateTime.now()
              .add(Duration(seconds: decodedBody['expiresIn'] ?? 3600))
              .toIso8601String(),
        );
        await storage.write(
          key: 'refreshToken',
          value: decodedBody['refreshToken'],
        );
        await storage.write(key: 'role', value: decodedBody['role'] ?? role);
        await storage.write(key: 'mobile', value: mobile);

        _showSnackBar(
          context: context,
          message: "Login successful!",
          isSuccess: true,
        );

        Navigator.pushNamedAndRemoveUntil(
          context,
          'yoga_main',
          (Route<dynamic> route) => false,
        );
      } else {
        // Parse error message from backend
        String errorMessage = "Login failed";
        try {
          final errorBody = response.body;
          if (errorBody.isNotEmpty) {
            errorMessage = errorBody;
          }
        } catch (e) {
          debugPrint("Error parsing error response: $e");
        }

        _showSnackBar(
          context: context,
          message: errorMessage,
          isSuccess: false,
        );
      }
    } catch (e) {
      debugPrint("❌ Error during signin: $e");
      if (context.mounted) {
        _showSnackBar(
          context: context,
          message: "Network error. Please check your connection.",
          isSuccess: false,
        );
      }
    }
  }

  // Get new access token using refresh token
  Future<int> getNewAccessToken({required BuildContext context}) async {
    String? refreshToken = await storage.read(key: 'refreshToken');
    if (refreshToken == null) {
      debugPrint("---No refresh token found");
      return 401;
    }

    if (!await isConnectedToInternet(context: context)) return 500;

    final Map<String, String> body = {"refreshToken": refreshToken};
    final jsonBody = json.encode(body);

    debugPrint("---Calling ${AppConstant.baseAdminUrl}/admin/auth/refresh");
    debugPrint("---Request body: $jsonBody");

    try {
      final http.Response response = await http
          .post(
            Uri.parse('${AppConstant.baseAdminUrl}/admin/auth/refresh'),
            headers: {'Content-Type': 'application/json'},
            body: jsonBody,
          )
          .timeout(
            requestTimeoutDuration,
            onTimeout: () => http.Response(
              'Request timed out after ${requestTimeoutDuration.inSeconds} seconds',
              408,
            ),
          );

      debugPrint("---Response: ${response.statusCode}");
      debugPrint("---Response body: ${response.body}");

      if (response.statusCode == 200) {
        final decodedBody = json.decode(response.body);

        await storage.write(
          key: 'accessToken',
          value: decodedBody['accessToken'],
        );
        await storage.write(
          key: 'expiresIn',
          value: DateTime.now()
              .add(Duration(seconds: decodedBody['expiresIn'] ?? 3600))
              .toIso8601String(),
        );
        await storage.write(
          key: 'refreshToken',
          value: decodedBody['refreshToken'],
        );

        if (context.mounted) {
          _showSnackBar(
            context: context,
            message: "Token refreshed successfully",
            isSuccess: true,
          );
        }
      } else if (response.statusCode == 400 || response.statusCode == 401) {
        // Invalid refresh token, clear storage and redirect to login
        debugPrint("Invalid refresh token, logging out");
        await storage.deleteAll();
        if (context.mounted) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            'login',
            (Route<dynamic> route) => false,
          );
        }
      }
      return response.statusCode;
    } catch (e) {
      debugPrint("---Error refreshing token: $e");
      return 500;
    }
  }

  // Logout user
  Future<void> logout({required BuildContext context}) async {
    try {
      // Clear all stored data
      await storage.deleteAll();

      debugPrint("---Logged out successfully");

      if (context.mounted) {
        _showSnackBar(
          context: context,
          message: "Logged out successfully",
          isSuccess: true,
        );

        // Redirect to login
        Navigator.pushNamedAndRemoveUntil(
          context,
          'login',
          (Route<dynamic> route) => false,
        );
      }
    } catch (e) {
      debugPrint("---Error during logout: $e");
      if (context.mounted) {
        _showSnackBar(
          context: context,
          message: "Logout failed",
          isSuccess: false,
        );
      }
    }
  }

  // Helper method to show snackbar
  void _showSnackBar({
    required BuildContext context,
    required String message,
    required bool isSuccess,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isSuccess ? Colors.green[600] : Colors.red[600],
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // Debug: Print stored tokens
  Future<void> debugPrintTokens() async {
    final accessToken = await storage.read(key: 'accessToken');
    final refreshToken = await storage.read(key: 'refreshToken');
    final expiresIn = await storage.read(key: 'expiresIn');
    final role = await storage.read(key: 'role');
    final mobile = await storage.read(key: 'mobile');

    debugPrint("---Stored Tokens:");
    debugPrint("---Mobile: $mobile");
    debugPrint("---Role: $role");
    debugPrint("---Access Token: $accessToken");
    debugPrint("---Refresh Token: $refreshToken");
    debugPrint("---Expires In: $expiresIn");
  }

  Future<int> requestUserId({required String accessToken}) async {
    final http.Response userIdResponse = await http
        .get(
          Uri.parse('${AppConstant.baseAdminUrl}/admin/user/get_id'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $accessToken',
          },
        )
        .timeout(
          requestTimeoutDuration,
          onTimeout: () {
            return http.Response(
              'Request timed out after ${requestTimeoutDuration.inSeconds} seconds',
              408,
            );
          },
        );

    debugPrint(
      "auth apis for user id : ${userIdResponse.statusCode} ${userIdResponse.body}",
    );
    if (userIdResponse.statusCode == 200) {
      storage.write(key: "userId", value: userIdResponse.body);
    }
    return userIdResponse.statusCode;
  }

  Future<bool> isUserProfileCreated() async {
    String? userId = await storage.read(key: "userId");

    return userId != null ? true : false;
  }
}

// lib/services/courses_service.dart

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:therayu_user/models/yoga_models.dart';
import 'package:therayu_user/services/user_service.dart';
import 'package:therayu_user/utils/constants.dart';

class CoursesService {
  // Yoga service runs on 8082 — separate from auth service on 8081
  static const String _baseUrl = "${AppConstant.baseUserUrl}/api/user";

  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  final Duration _timeout = const Duration(seconds: 10);

  Future<Map<String, String>> _headersWithToken() async {
    final token = await _storage.read(key: 'accessToken');
    debugPrint("Bearer $token");
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<int> _getUserId() async {
    final raw = await _storage.read(key: 'userId');
    return int.tryParse(raw ?? '') ?? 1;
  }

  Future<Map<String, dynamic>> _get(String path) async {
    final headers = await _headersWithToken();
    final uri = Uri.parse('$_baseUrl$path');
    debugPrint('🌐 GET $uri');
    debugPrint('🔑 Token present: ${headers.containsKey('Authorization')}');

    final response = await http
        .get(uri, headers: headers)
        .timeout(_timeout, onTimeout: () => http.Response('Request timed out', 408));

    debugPrint('📥 Status: ${response.statusCode}');
    debugPrint('📥 Body: ${response.body}');

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    }

    final body = jsonDecode(response.body);
    final msg = (body is Map && body['message'] != null)
        ? body['message'] as String
        : 'Request failed (${response.statusCode})';
    throw Exception(msg);
  }

  // ──────────────────────────────────────────────────────────────
  // CoursesBloc calls → TopCourseModel / TopInstructorModel
  // (matches courses_state and courses_screen)
  // ──────────────────────────────────────────────────────────────

  // for top courses and instructor, recommended courses
  Future<Map<String, dynamic>> getSessions() async {
    final userId = await _getUserId();
    final json = await _get('/$userId/session');
    await Future.delayed(Duration(seconds: 4));
    return json;
  }

  // for active and past courses
  Future<Map<String, dynamic>> getActiveAndPastCourses() async {
    final userId = await _getUserId();
    final json = await _get('/$userId/sessions');
    await Future.delayed(Duration(seconds: 4));
    return json;
  }

  Future<List<TopCourseModel>> fetchTopCourses() async {
    final userId = await _getUserId();
    final json = await _get('/$userId/session');
    final list = json['topCourses'] as List<dynamic>? ?? [];
    return list
        .map((e) => TopCourseModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<TopInstructorModel>> fetchTopInstructors() async {
    final userId = await _getUserId();
    final json = await _get('/$userId/session');
    final list = json['topInstructors'] as List<dynamic>? ?? [];
    return list
        .map((e) => TopInstructorModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<TopCourseModel>> fetchRecommendedCourses() async {
    final userId = await _getUserId();
    final json = await _get('/$userId/session');
    final list = json['topCourses'] as List<dynamic>? ?? [];
    return list
        .map((e) => TopCourseModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // ──────────────────────────────────────────────────────────────
  // ActiveCoursesBloc calls → UserOngoingSessionModel / UserPastSessionModel
  // (matches active_courses_state and active_courses_screen)
  // ──────────────────────────────────────────────────────────────

  Future<List<UserOngoingSessionModel>> fetchActiveCourses() async {
    final userId = await _getUserId();
    final json = await _get('/$userId/sessions');
    final list = json['ongoing'] as List<dynamic>? ?? [];
    return list
        .map((e) => UserOngoingSessionModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<UserPastSessionModel>> fetchPastCourses() async {
    final userId = await _getUserId();
    final json = await _get('/$userId/sessions');
    final list = json['past'] as List<dynamic>? ?? [];
    return list
        .map((e) => UserPastSessionModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
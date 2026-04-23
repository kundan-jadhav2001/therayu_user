import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:therayu_user/models/responses/doctor_availability_model.dart';
import 'package:therayu_user/models/responses/doctor_profile_response_model.dart';
import 'package:therayu_user/models/responses/top_doctor_response_model.dart';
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
    debugPrint("Bearer $token");
    return {...headers, 'Authorization': 'Bearer $token'};
  }

  Future<bool> isTokenValid() async {
    String? tokenExpiry = await storage.read(key: 'expiresIn');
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

  Future<TopDoctorResponseModel> getTopDoctors() async {
    try {
      final http.Response response = await http.get(
        Uri.parse("$userBaseUrl/doctor"),
        headers: headers,
      );
      final jsonBody = jsonDecode(response.body);
      debugPrint(
        "Response from top doctors endpoint ${response.statusCode} : $jsonBody",
      );
      if (response.statusCode == 200) {
        final TopDoctorResponseModel topDoctorResponse =
            TopDoctorResponseModel.fromJson(jsonBody);
        return topDoctorResponse;
      } else {
        throw jsonBody.toString();
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<DoctorProfileResponseModel> getDoctorDetails(int doctorId) async {
    try {
      final http.Response response = await http.get(
        Uri.parse("$userBaseUrl/doctor/$doctorId"),
        headers: await headersWithToken(),
      );
      final jsonBody = jsonDecode(response.body);
      if (response.statusCode == 200) {
        final doctorProfileResponse = DoctorProfileResponseModel.fromJson(
          jsonBody,
        );
        return doctorProfileResponse;
      } else {
        throw jsonBody.toString();
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Fetches the doctor's weekly availability schedule.
  /// Endpoint: GET api/user/doctors/{doctorId}/availability
  Future<DoctorAvailabilityModel> getDoctorAvailability(int doctorId) async {
    try {
      final http.Response response = await http
          .get(
            Uri.parse("$userBaseUrl/doctors/$doctorId/availability"),
            headers: await headersWithToken(),
          )
          .timeout(requestTimeoutDuration, onTimeout: timeoutMessage);
      final jsonBody = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return DoctorAvailabilityModel.fromJson(jsonBody);
      } else {
        throw jsonBody.toString();
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Fetches already-booked appointment start times for a doctor.
  /// Returns a list of "HH:mm" strings (24-hour) representing booked slots.
  /// Endpoint: GET api/user/doctors/{doctorId}/booked-slots?date=YYYY-MM-DD
  Future<List<String>> getBookedSlots(int doctorId, DateTime date) async {
    try {
      final dateStr =
          "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
      final http.Response response = await http
          .get(
            Uri.parse(
              "$userBaseUrl/doctors/$doctorId/booked-slots?date=$dateStr",
            ),
            headers: await headersWithToken(),
          )
          .timeout(requestTimeoutDuration, onTimeout: timeoutMessage);
      if (response.statusCode == 200) {
        final List<dynamic> jsonBody = jsonDecode(response.body);
        return jsonBody.map((e) => e.toString()).toList();
      } else {
        // Return empty list instead of throwing — booked slots
        // are best-effort; UI should still show available slots.
        debugPrint("getBookedSlots failed: ${response.body}");
        return [];
      }
    } catch (e) {
      debugPrint("getBookedSlots error: $e");
      return [];
    }
  }
}

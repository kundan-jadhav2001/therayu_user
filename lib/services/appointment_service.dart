import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:therayu_user/models/appointment/create_appointment_model.dart';
import 'package:therayu_user/utils/constants.dart';
import 'package:http/http.dart' as http;

class AppointmentService {
  final String baseUserUrl = AppConstant.baseUserUrl;
  final FlutterSecureStorage storage = FlutterSecureStorage();
  final Duration requestTimeoutDuration = const Duration(seconds: 10);

  http.Response Function() get timeoutMessage => () {
    return http.Response(
      'Request timed out after ${requestTimeoutDuration.inSeconds} seconds',
      408,
    );
  };

  Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<int> getUserId() async {
    final raw = await storage.read(key: 'userId');
    return int.tryParse(raw ?? '') ?? 1;
  }

  Future<Map<String, String>> headersWithToken() async {
    final token = await storage.read(key: "accessToken");
    return {...headers, 'Authorization': 'Bearer $token'};
  }

  Future<int> createAppointment({
    required int drId,
    required CreateAppointmentModel createAppointmentModel,
  }) async {
    try {
      final int userId = await getUserId();
      debugPrint(
        "Create Appointment request: ${createAppointmentModel.toMap()}",
      );
      final http.Response response = await http
          .post(
            Uri.parse("$baseUserUrl/api/user/$userId/doctor/$drId/appointment"),
            headers: await headersWithToken(),
            body: jsonEncode(createAppointmentModel.toMap()),
          )
          .timeout(requestTimeoutDuration, onTimeout: timeoutMessage);
      debugPrint(
        "response from create appointment : ${response.statusCode} : ${response.body} ",
      );
      if (response.statusCode == 201) {
        final int? appointmentId = jsonDecode(response.body);
        if (appointmentId == null) {
          debugPrint(jsonDecode(response.body));
          throw Exception("Appointment Creation Failed!");
        } else {
          return appointmentId;
        }
      } else {
        throw Exception(response.body);
      }
    } catch (e) {
      rethrow;
    }
  }
}

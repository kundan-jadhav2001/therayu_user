// lib/home/repository/home_repository.dart

import 'dart:async';
import 'package:therayu_user/model/dashboard_model.dart';
import 'model/dashboard_model.dart';

import '../models/dashboard_model.dart';

class HomeRepository {
  Future<DashboardModel> fetchDashboard(String serviceType) async {
    /// Simulating network delay
    await Future.delayed(const Duration(seconds: 1));

    /// Dummy response (replace with real API later)
    final Map<String, dynamic> dummyJson = {
      "bannerImage": "assets/images/banner.png",
      "doctors": [
        {
          "name": serviceType == "yoga" ? "Dr. Hema" : "Dr. Hamza",
          "speciality": serviceType == "yoga" ? "Physiotherapist" : "Ortho",
          "time": "10:30 AM - 3:30",
          "fee": serviceType == "yoga" ? "₹300" : "₹1000",
          "rating": "4.9",
          "image": serviceType == "yoga"
              ? "assets/images/female_doctor.png"
              : "assets/images/male_doctor.png",
        },
      ],
    };

    return DashboardModel.fromJson(dummyJson);
  }
}

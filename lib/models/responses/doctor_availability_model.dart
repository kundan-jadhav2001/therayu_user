import 'package:equatable/equatable.dart';

class DoctorAvailabilityModel extends Equatable {
  final String primaryAddress;
  final List<DayAvailabilityModel> availability;

  DoctorAvailabilityModel({
    required this.primaryAddress,
    required this.availability,
  });

  factory DoctorAvailabilityModel.fromJson(Map<String, dynamic> json) {
    return DoctorAvailabilityModel(
      primaryAddress: json['primary_address'] as String? ?? '',
      availability: (json['availability'] as List? ?? [])
          .map((e) => DayAvailabilityModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  List<Object?> get props => [primaryAddress, availability];
}

class DayAvailabilityModel extends Equatable {
  final String dayOfWeek;
  final OnlineAvailability? online;
  final OfflineAvailability? offline;

  DayAvailabilityModel({required this.dayOfWeek, this.online, this.offline});

  factory DayAvailabilityModel.fromJson(Map<String, dynamic> json) {
    return DayAvailabilityModel(
      dayOfWeek: json['dayOfWeek'] as String,
      online: json['online'] != null
          ? OnlineAvailability.fromJson(json['online'] as Map<String, dynamic>)
          : null,
      offline: json['offline'] != null
          ? OfflineAvailability.fromJson(
              json['offline'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  @override
  List<Object?> get props => [dayOfWeek, online, offline];
}

class OnlineAvailability extends Equatable {
  final String startTime;
  final String endTime;
  final int sessionDuration;
  final int breakDuration;

  OnlineAvailability({
    required this.startTime,
    required this.endTime,
    required this.sessionDuration,
    required this.breakDuration,
  });

  int get slotDuration => sessionDuration + breakDuration;

  factory OnlineAvailability.fromJson(Map<String, dynamic> json) {
    return OnlineAvailability(
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
      sessionDuration: json['sessionDuration'] as int,
      breakDuration: json['breakDuration'] as int,
    );
  }

  @override
  List<Object?> get props => [
    startTime,
    endTime,
    sessionDuration,
    breakDuration,
  ];
}

class OfflineAvailability extends Equatable {
  final String startTime;
  final String endTime;
  final int sessionDuration;
  final int breakDuration;
  final String? clinicAddress;

  OfflineAvailability({
    required this.startTime,
    required this.endTime,
    required this.sessionDuration,
    required this.breakDuration,
    this.clinicAddress,
  });

  int get slotDuration => sessionDuration + breakDuration;

  factory OfflineAvailability.fromJson(Map<String, dynamic> json) {
    return OfflineAvailability(
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
      sessionDuration: json['sessionDuration'] as int,
      breakDuration: json['breakDuration'] as int,
      clinicAddress: json['clinicAddress'] as String?,
    );
  }

  @override
  List<Object?> get props => [
    startTime,
    endTime,
    sessionDuration,
    breakDuration,
    clinicAddress,
  ];
}

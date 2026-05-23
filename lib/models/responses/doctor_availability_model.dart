import 'package:equatable/equatable.dart';

class DoctorAvailabilityModel extends Equatable {
  final int? timeSlotId;
  final String? dayOfWeek;
  final String? onlineStartTime;
  final String? onlineEndTime;
  final int? onlineBreakDuration;
  final int? onlineSessionDuration;
  final String? offlineStartTime;
  final String? offlineEndTime;
  final String? offlineBreakDuration;
  final String? offlineSessionDuration;
  final String? doctorName;
  final String? mode;
  final String? offlineAddress;
  final List<TimeSlot>? onlineSlots;
  final List<TimeSlot>? offlineSlots;

  const DoctorAvailabilityModel({
    this.timeSlotId,
    this.dayOfWeek,
    this.onlineStartTime,
    this.onlineEndTime,
    this.onlineBreakDuration,
    this.onlineSessionDuration,
    this.offlineStartTime,
    this.offlineEndTime,
    this.offlineBreakDuration,
    this.offlineSessionDuration,
    this.doctorName,
    this.mode,
    this.offlineAddress,
    this.onlineSlots,
    this.offlineSlots,
  });

  factory DoctorAvailabilityModel.fromJson(Map<String, dynamic> json) {
    return DoctorAvailabilityModel(
      timeSlotId: json['timeSlotId'] as int?,
      dayOfWeek: json['dayOfWeek'] as String?,
      onlineStartTime: json['onlineStartTime'] as String?,
      onlineEndTime: json['onlineEndTime'] as String?,
      onlineBreakDuration: json['onlineBreakDuration'] as int?,
      onlineSessionDuration: json['onlineSessionDuration'] as int?,
      offlineStartTime: json['offlineStartTime'] as String?,
      offlineEndTime: json['offlineEndTime'] as String?,
      offlineBreakDuration: json['offlineBreakDuration'] as String?,
      offlineSessionDuration: json['offlineSessionDuration'] as String?,
      doctorName: json['doctorName'] as String?,
      mode: json['mode'] as String?,
      offlineAddress: json['offlineAddress'] as String?,
      // Mapping the List of JSON objects to a List of TimeSlot objects
      onlineSlots: (json['onlineSlots'] as List<dynamic>?)
          ?.map((e) => TimeSlot.fromJson(e as Map<String, dynamic>))
          .toList(),
      offlineSlots: (json['offlineSlots'] as List<dynamic>?)
          ?.map((e) => TimeSlot.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'timeSlotId': timeSlotId,
      'dayOfWeek': dayOfWeek,
      'onlineStartTime': onlineStartTime,
      'onlineEndTime': onlineEndTime,
      'onlineBreakDuration': onlineBreakDuration,
      'onlineSessionDuration': onlineSessionDuration,
      'offlineStartTime': offlineStartTime,
      'offlineEndTime': offlineEndTime,
      'offlineBreakDuration': offlineBreakDuration,
      'offlineSessionDuration': offlineSessionDuration,
      'doctorName': doctorName,
      'mode': mode,
      'offlineAddress': offlineAddress,
      // Converting the List of objects back to a List of JSON maps
      'onlineSlots': onlineSlots?.map((e) => e.toJson()).toList(),
      'offlineSlots': offlineSlots?.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [timeSlotId];
}

class TimeSlot extends Equatable {
  final String startTime;
  final String endTime;
  final bool booked;
  final bool active;
  final bool holiday;

  const TimeSlot({
    required this.startTime,
    required this.endTime,
    required this.booked,
    required this.active,
    required this.holiday,
  });

  factory TimeSlot.fromJson(Map<String, dynamic> json) {
    return TimeSlot(
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
      booked: json['booked'] as bool,
      active: json['active'] as bool,
      holiday: json['holiday'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'startTime': startTime,
      'endTime': endTime,
      'booked': booked,
      'active': active,
      'holiday': holiday,
    };
  }

  @override
  List<Object?> get props => [startTime, endTime, booked, active, holiday];
}

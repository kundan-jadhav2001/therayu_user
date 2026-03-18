import 'package:therayu_user/utils/enums.dart';

class CreateAppointmentModel {
  final Consultation mode;
  final int drId;
  final int userId;
  final String dayOfWeek;
  final DateTime startTime;
  final double amount;

  CreateAppointmentModel({
    required this.mode,
    required this.drId,
    required this.userId,
    required this.dayOfWeek,
    required this.startTime,
    required this.amount,
  });

  CreateAppointmentModel copyWith({
    Consultation? mode,
    int? drId,
    int? userId,
    String? dayOfWeek,
    DateTime? startTime,
    double? amount,
  }) {
    return CreateAppointmentModel(
      mode: mode ?? this.mode,
      drId: drId ?? this.drId,
      userId: userId ?? this.userId,
      dayOfWeek: dayOfWeek ?? this.dayOfWeek,
      startTime: startTime ?? this.startTime,
      amount: amount ?? this.amount,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      "mode": mode.apiValue,
      "drId": drId,
      "userId": userId,
      "dayOfWeek": dayOfWeek,
      "startTime": startTime.toIso8601String(),
      "amount": amount,
    };
  }
}

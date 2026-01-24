import 'package:equatable/equatable.dart';
import 'package:therayu_user/utils/enums.dart';

enum AppointmentCategory { yoga, labScan, doctor }

class ScheduleModel extends Equatable {
  final String id;
  final String title;
  final String providerName;
  final AppointmentCategory category;
  final AppointmentStatus status;
  final DateTime scheduledAt;
  final AppointmentMode mode;

  const ScheduleModel({
    required this.id,
    required this.title,
    required this.providerName,
    required this.category,
    required this.status,
    required this.scheduledAt,
    required this.mode,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    providerName,
    category,
    status,
    scheduledAt,
    mode,
  ];
}

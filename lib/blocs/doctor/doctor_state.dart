import 'package:equatable/equatable.dart';
import 'package:therayu_user/models/responses/doctor_availability_model.dart';
import 'package:therayu_user/models/responses/doctor_profile_response_model.dart';

abstract class DoctorState extends Equatable {
  const DoctorState();
  @override
  List<Object?> get props => [];
}

class DoctorInitial extends DoctorState {}

class DoctorLoading extends DoctorState {}

class DoctorLoaded extends DoctorState {
  final DoctorProfileResponseModel doctorDetails;

  const DoctorLoaded({required this.doctorDetails});
  @override
  List<Object?> get props => [doctorDetails];
}

class DoctorError extends DoctorState {
  final String message;
  const DoctorError(this.message);
  @override
  List<Object?> get props => [message];
}

// ── Availability States ──────────────────────────────────────────────────────

class DoctorAvailabilityLoading extends DoctorState {}

class DoctorAvailabilityLoaded extends DoctorState {
  final DoctorAvailabilityModel availability;

  /// "HH:mm" strings (24-hour) of already-booked start times for [selectedDate].
  final List<String> bookedSlots;

  /// The date for which [bookedSlots] was fetched.
  final DateTime selectedDate;

  const DoctorAvailabilityLoaded({
    required this.availability,
    required this.bookedSlots,
    required this.selectedDate,
  });

  @override
  List<Object?> get props => [availability, bookedSlots, selectedDate];
}

class DoctorAvailabilityError extends DoctorState {
  final String message;
  const DoctorAvailabilityError(this.message);
  @override
  List<Object?> get props => [message];
}

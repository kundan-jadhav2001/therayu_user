import 'package:equatable/equatable.dart';
import 'package:therayu_user/models/doctor_model.dart';

abstract class DoctorState extends Equatable {
  const DoctorState();
  @override
  List<Object?> get props => [];
}

class DoctorInitial extends DoctorState {}
class DoctorLoading extends DoctorState {}

class DoctorLoaded extends DoctorState {
  final DoctorModel doctor;
  const DoctorLoaded(this.doctor);
  @override
  List<Object?> get props => [doctor];
}

class DoctorError extends DoctorState {
  final String message;
  const DoctorError(this.message);
  @override
  List<Object?> get props => [message];
}
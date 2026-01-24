import 'package:equatable/equatable.dart';
import 'package:therayu_user/models/doctor_model.dart';
import 'package:therayu_user/models/review_model.dart';

abstract class DoctorState extends Equatable {
  const DoctorState();
  @override
  List<Object?> get props => [];
}

class DoctorInitial extends DoctorState {}
class DoctorLoading extends DoctorState {}

class DoctorLoaded extends DoctorState {
  final DoctorModel doctor;
  final List<ReviewModel> reviews;

  const DoctorLoaded({required this.doctor, required this.reviews});
  @override
  List<Object?> get props => [doctor, reviews];
}

class DoctorError extends DoctorState {
  final String message;
  const DoctorError(this.message);
  @override
  List<Object?> get props => [message];
}
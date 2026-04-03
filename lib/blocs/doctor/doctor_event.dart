import 'package:equatable/equatable.dart';

abstract class DoctorEvent extends Equatable {
  const DoctorEvent();
  @override
  List<Object?> get props => [];
}

class LoadDoctorDetails extends DoctorEvent {
  final int doctorId;
  const LoadDoctorDetails({required this.doctorId});

  @override
  List<Object?> get props => [doctorId];
}
import 'package:equatable/equatable.dart';

abstract class InstructorEvent extends Equatable {
  const InstructorEvent();
  @override
  List<Object?> get props => [];
}

class LoadInstructorDetails extends InstructorEvent {
  final String instructorId;

  const LoadInstructorDetails(this.instructorId);

  @override
  List<Object?> get props => [instructorId];
}

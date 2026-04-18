import 'package:equatable/equatable.dart';
import 'package:therayu_user/models/yoga_models.dart';

abstract class SessionState extends Equatable {
  const SessionState();
  @override
  List<Object?> get props => [];
}

class SessionInitial extends SessionState {}

class SessionLoading extends SessionState {}

class SessionLoaded extends SessionState {
  final List<TopCourseModel> topCourses;
  final List<TopInstructorModel> topInstructors;
  final List<TopCourseModel> recommendedCourses;

  const SessionLoaded({
    required this.topCourses,
    required this.topInstructors,
    required this.recommendedCourses,
  });

  @override
  List<Object?> get props => [topCourses, topInstructors, recommendedCourses];
}

class SessionError extends SessionState {
  final String message;
  const SessionError({required this.message});
  @override
  List<Object?> get props => [message];
}

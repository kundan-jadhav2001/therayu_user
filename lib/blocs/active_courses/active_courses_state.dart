import 'package:equatable/equatable.dart';
import 'package:therayu_user/models/yoga_models.dart';

abstract class ActiveCoursesState extends Equatable {
  const ActiveCoursesState();
  @override
  List<Object?> get props => [];
}

class ActiveCoursesInitial extends ActiveCoursesState {}

class ActiveCoursesLoading extends ActiveCoursesState {}

class ActiveCoursesLoaded extends ActiveCoursesState {
  final List<UserOngoingSessionModel> activeCourses;
  final List<UserPastSessionModel> pastCourses;

  const ActiveCoursesLoaded({
    required this.activeCourses,
    required this.pastCourses,
  });

  ActiveCoursesLoaded copyWith({
    List<UserOngoingSessionModel>? activeCourses,
    List<UserPastSessionModel>? pastCourses,
  }) {
    return ActiveCoursesLoaded(
      activeCourses: activeCourses ?? this.activeCourses,
      pastCourses: pastCourses ?? this.pastCourses,
    );
  }

  @override
  List<Object?> get props => [activeCourses, pastCourses];
}

class ActiveCoursesError extends ActiveCoursesState {
  final String message;
  const ActiveCoursesError({required this.message});
  @override
  List<Object?> get props => [message];
}

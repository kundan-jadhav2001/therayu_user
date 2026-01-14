import 'package:equatable/equatable.dart';
import 'package:therayu_user/models/course_model.dart';

class ActiveCoursesState extends Equatable {
  final List<CourseModel> activeCourses;
  final List<CourseModel> pastCourses;

  final bool isActiveCourseLoading;
  final bool isPastCoursesLoading;

  final String? activeCoursesError;
  final String? pastCoursesError;



  const ActiveCoursesState({
    this.activeCourses = const [],
    this.pastCourses = const [],
    this.isActiveCourseLoading = false,
    this.isPastCoursesLoading = false,
    this.activeCoursesError,
    this.pastCoursesError,
  });

  ActiveCoursesState copyWith({
    List<CourseModel>? activeCourses,
    List<CourseModel>? pastCourses,
    bool?  isActiveCourseLoading,
    bool? isPastCoursesLoading,
    String? activeCoursesError,
    String? pastCoursesError,
}) {
    return ActiveCoursesState(
      activeCourses: activeCourses ?? this.activeCourses,
      pastCourses: pastCourses ?? this.pastCourses,
      isActiveCourseLoading: isActiveCourseLoading ?? this.isActiveCourseLoading,
      isPastCoursesLoading: isPastCoursesLoading ?? this.isPastCoursesLoading,
      activeCoursesError: activeCoursesError ?? this.activeCoursesError,
      pastCoursesError: pastCoursesError ?? this.pastCoursesError
    );
  }


  @override
  List<Object?> get props => [
    activeCourses,
    pastCourses,
    isPastCoursesLoading,
    isActiveCourseLoading,
    activeCoursesError,
    pastCoursesError,
  ];

}

import 'package:equatable/equatable.dart';
import 'package:therayu_user/models/course_model.dart';
import 'package:therayu_user/models/instructor_model.dart';

class CoursesState extends Equatable {
  final bool isTopCoursesLoading;
  final bool isInstructorsLoading;
  final bool isRecommendedLoading;

  final List<CourseModel> topCourses;
  final List<InstructorModel> topInstructors;
  final List<CourseModel> recommendedCourses;

  final String? topCoursesError;
  final String? instructorsError;
  final String? recommendedError;

  const CoursesState({
    this.isTopCoursesLoading = false,
    this.isInstructorsLoading = false,
    this.isRecommendedLoading = false,
    this.topCourses = const [],
    this.topInstructors = const [],
    this.recommendedCourses = const [],
    this.topCoursesError,
    this.instructorsError,
    this.recommendedError,
  });

  CoursesState copyWith({
    bool? isTopCoursesLoading,
    bool? isInstructorsLoading,
    bool? isRecommendedLoading,
    List<CourseModel>? topCourses,
    List<InstructorModel>? topInstructors,
    List<CourseModel>? recommendedCourses,
    String? topCoursesError,
    String? instructorsError,
    String? recommendedError,
  }) {
    return CoursesState(
      isTopCoursesLoading:
      isTopCoursesLoading ?? this.isTopCoursesLoading,
      isInstructorsLoading:
      isInstructorsLoading ?? this.isInstructorsLoading,
      isRecommendedLoading:
      isRecommendedLoading ?? this.isRecommendedLoading,
      topCourses: topCourses ?? this.topCourses,
      topInstructors: topInstructors ?? this.topInstructors,
      recommendedCourses:
      recommendedCourses ?? this.recommendedCourses,
      topCoursesError: topCoursesError,
      instructorsError: instructorsError,
      recommendedError: recommendedError,
    );
  }

  @override
  List<Object?> get props => [
    isTopCoursesLoading,
    isInstructorsLoading,
    isRecommendedLoading,
    topCourses,
    topInstructors,
    recommendedCourses,
    topCoursesError,
    instructorsError,
    recommendedError,
  ];
}

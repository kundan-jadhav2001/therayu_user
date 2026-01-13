import 'package:equatable/equatable.dart';
import 'package:therayu_user/models/course_model.dart';
import 'package:therayu_user/models/instructor_model.dart';
import 'package:therayu_user/models/review_model.dart';

class InstructorState extends Equatable {
  // Profile
  final InstructorModel? instructor;
  final bool isProfileLoading;

  // Courses
  final List<CourseModel> courses;
  final bool isCoursesLoading;

  // Reviews
  final List<ReviewModel> reviews;
  final bool isReviewsLoading;

  // Error
  final String? error;

  const InstructorState({
    this.instructor,
    this.courses = const [],
    this.reviews = const [],
    this.isProfileLoading = false,
    this.isCoursesLoading = false,
    this.isReviewsLoading = false,
    this.error,
  });

  InstructorState copyWith({
    InstructorModel? instructor,
    List<CourseModel>? courses,
    List<ReviewModel>? reviews,
    bool? isProfileLoading,
    bool? isCoursesLoading,
    bool? isReviewsLoading,
    String? error,
  }) {
    return InstructorState(
      instructor: instructor ?? this.instructor,
      courses: courses ?? this.courses,
      reviews: reviews ?? this.reviews,
      isProfileLoading: isProfileLoading ?? this.isProfileLoading,
      isCoursesLoading: isCoursesLoading ?? this.isCoursesLoading,
      isReviewsLoading: isReviewsLoading ?? this.isReviewsLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    instructor,
    courses,
    reviews,
    isProfileLoading,
    isCoursesLoading,
    isReviewsLoading,
    error,
  ];
}

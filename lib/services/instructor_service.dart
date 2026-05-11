// lib/services/instructor_service.dart

import 'package:therayu_user/models/yoga_models.dart';
import 'package:therayu_user/services/courses_service.dart';

// InstructorService delegates to CoursesService since both hit the same
// GET /api/user/{userId}/session endpoint. Kept as a separate class so
// CoursesBloc's constructor signature doesn't need to change.
class InstructorService {
  final CoursesService _coursesService = CoursesService();

  Future<List<TopInstructorModel>> fetchTopInstructors() {
    return _coursesService.fetchTopInstructors();
  }
}
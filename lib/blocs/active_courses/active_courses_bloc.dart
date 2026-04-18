import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/models/yoga_models.dart';
import 'package:therayu_user/services/courses_service.dart';
import 'active_courses_event.dart';
import 'active_courses_state.dart';

class ActiveCoursesBloc extends Bloc<ActiveCoursesEvent, ActiveCoursesState> {
  final CoursesService courseService = CoursesService();

  ActiveCoursesBloc() : super(ActiveCoursesInitial()) {
    on<LoadActiveAndPastCourses>(_onLoadActiveAndPastCourses);
    on<RefreshActiveAndPastCourses>(_onRefreshActiveAndPastCourses);
  }

  Future<void> _onLoadActiveAndPastCourses(
    LoadActiveAndPastCourses event,
    Emitter<ActiveCoursesState> emit,
  ) async {
    emit(ActiveCoursesLoading());
    try {
      final json = await courseService.getActiveAndPastCourses();
      final activeCourse = (json['ongoing'] ?? []) as List;
      final pastCourse = (json['past'] ?? []) as List;
      emit(
        ActiveCoursesLoaded(
          activeCourses: activeCourse
              .map((e) => UserOngoingSessionModel.fromJson(e))
              .toList(),
          pastCourses: pastCourse
              .map((e) => UserPastSessionModel.fromJson(e))
              .toList(),
        ),
      );
    } catch (e) {
      emit(ActiveCoursesError(message: e.toString()));
    }
  }

  Future<void> _onRefreshActiveAndPastCourses(
    RefreshActiveAndPastCourses event,
    Emitter<ActiveCoursesState> emit,
  ) async {
    add(LoadActiveAndPastCourses());
  }
}

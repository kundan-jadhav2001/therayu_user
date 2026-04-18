import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/session/session_event.dart';
import 'package:therayu_user/blocs/session/session_state.dart';
import 'package:therayu_user/models/yoga_models.dart';
import 'package:therayu_user/services/courses_service.dart';

class SessionBloc extends Bloc<SessionEvent, SessionState> {
  final CoursesService coursesService = CoursesService();
  SessionBloc() : super(SessionInitial()) {
    on<LoadSessions>(_onLoadSessions);
  }

  Future<void> _onLoadSessions(
    LoadSessions event,
    Emitter<SessionState> emit,
  ) async {
    try {
      emit(SessionLoading());

      Map<String, dynamic> sessions = await coursesService.getSessions();

      final topCourses = (sessions['topCourses'] ?? []) as List;
      final topInstructor = (sessions['topInstructors'] ?? []) as List;
      final recommendedCourses = (sessions['recommendedCourses'] ?? []) as List;

      emit(
        SessionLoaded(
          topCourses: topCourses
              .map((e) => TopCourseModel.fromJson(e))
              .toList(),
          topInstructors: topInstructor
              .map((e) => TopInstructorModel.fromJson(e))
              .toList(),
          recommendedCourses: recommendedCourses
              .map((e) => TopCourseModel.fromJson(e))
              .toList(),
        ),
      );
    } catch (e) {
      emit(SessionError(message: e.toString()));
    }
  }
}

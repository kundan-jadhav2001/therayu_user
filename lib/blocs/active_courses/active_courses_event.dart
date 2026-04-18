import 'package:equatable/equatable.dart';

abstract class ActiveCoursesEvent extends Equatable {
  const ActiveCoursesEvent();

  @override
  List<Object?> get props => [];
}

class LoadActiveAndPastCourses extends ActiveCoursesEvent {}

class RefreshActiveAndPastCourses extends ActiveCoursesEvent {}

import 'package:equatable/equatable.dart';
import 'package:therayu_user/models/schedule_model.dart';

abstract class ScheduleEvent extends Equatable {
  const ScheduleEvent();

  @override
  List<Object?> get props => [];
}

class LoadSchedule extends ScheduleEvent {}

class FilterScheduleByCategory extends ScheduleEvent {
  final AppointmentCategory? category;

  const FilterScheduleByCategory({required this.category});

  @override
  List<Object?> get props => [category];
}
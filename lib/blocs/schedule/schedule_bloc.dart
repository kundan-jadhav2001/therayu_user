import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/schedule/schedule_event.dart';
import 'package:therayu_user/blocs/schedule/schedule_state.dart';
import 'package:therayu_user/models/schedule_model.dart';
import 'package:therayu_user/utils/enums.dart';

class ScheduleBloc extends Bloc<ScheduleEvent, ScheduleState> {
  ScheduleBloc() : super(ScheduleInitial()) {
    on<LoadSchedule>(_onLoadSchedule);
    on<FilterScheduleByCategory>(_onFilterScheduleByCategory);
  }

  Future<void> _onLoadSchedule(
    LoadSchedule event,
    Emitter<ScheduleState> emit,
  ) async {
    emit(ScheduleLoading());
    try {
      await Future.delayed(Duration(seconds: 2));

      final List<ScheduleModel> mockSchedules = [
        // -------------------------------------
        // YOGA SCHEDULES
        // -------------------------------------
        ScheduleModel(
          id: "sch_001",
          title: "Morning Yoga — Breath & Balance",
          providerName: "Kishan Tandel",
          category: AppointmentCategory.yoga,
          status: AppointmentStatus.confirmed,
          scheduledAt: DateTime(2025, 01, 25, 6, 30),
          mode: AppointmentMode.onlineGroup,
        ),
        ScheduleModel(
          id: "sch_002",
          title: "Deep Stretching Yoga",
          providerName: "Riya Kapoor",
          category: AppointmentCategory.yoga,
          status: AppointmentStatus.reschedule,
          scheduledAt: DateTime(2025, 01, 28, 7, 00),
          mode: AppointmentMode.videoConsult,
        ),
        ScheduleModel(
          id: "sch_003",
          title: "Evening Relax Yoga",
          providerName: "Ananya Sharma",
          category: AppointmentCategory.yoga,
          status: AppointmentStatus.cancelled,
          scheduledAt: DateTime(2025, 02, 01, 18, 30),
          mode: AppointmentMode.onlineGroup,
        ),

        // -------------------------------------
        // LAB & SCAN SCHEDULES
        // -------------------------------------
        ScheduleModel(
          id: "sch_004",
          title: "CBC Blood Test",
          providerName: "SRL Diagnostics",
          category: AppointmentCategory.labScan,
          status: AppointmentStatus.confirmed,
          scheduledAt: DateTime(2025, 01, 26, 9, 00),
          mode: AppointmentMode.labVisit,
        ),
        ScheduleModel(
          id: "sch_005",
          title: "Full Body Checkup",
          providerName: "Apex Labs",
          category: AppointmentCategory.labScan,
          status: AppointmentStatus.reschedule,
          scheduledAt: DateTime(2025, 02, 02, 11, 00),
          mode: AppointmentMode.homeConsult,
        ),
        ScheduleModel(
          id: "sch_006",
          title: "X-Ray - Lower Back",
          providerName: "Sunrise Diagnostics",
          category: AppointmentCategory.labScan,
          status: AppointmentStatus.confirmed,
          scheduledAt: DateTime(2025, 02, 05, 15, 30),
          mode: AppointmentMode.labVisit,
        ),

        // -------------------------------------
        // DOCTOR SCHEDULES
        // -------------------------------------
        ScheduleModel(
          id: "sch_007",
          title: "Orthopedic Consultation",
          providerName: "Dr. John Doe",
          category: AppointmentCategory.doctor,
          status: AppointmentStatus.confirmed,
          scheduledAt: DateTime(2025, 01, 29, 10, 00),
          mode: AppointmentMode.videoConsult,
        ),
        ScheduleModel(
          id: "sch_008",
          title: "Dermatology Checkup",
          providerName: "Dr. Priya Singh",
          category: AppointmentCategory.doctor,
          status: AppointmentStatus.cancelled,
          scheduledAt: DateTime(2025, 02, 03, 16, 00),
          mode: AppointmentMode.homeConsult,
        ),
        ScheduleModel(
          id: "sch_009",
          title: "Diet & Nutrition Follow-up",
          providerName: "Dr. Meera Patel",
          category: AppointmentCategory.doctor,
          status: AppointmentStatus.reschedule,
          scheduledAt: DateTime(2025, 02, 04, 9, 30),
          mode: AppointmentMode.videoConsult,
        ),
      ];

      emit(
        ScheduleLoaded(
          allSchedules: mockSchedules,
          filteredSchedules: mockSchedules,
          currentCategory: null,
        ),
      );
    } catch (e) {
      emit(ScheduleError(e.toString()));
    }
  }

  void _onFilterScheduleByCategory(
    FilterScheduleByCategory event,
    Emitter<ScheduleState> emit,
  ) async {
    if (state is ScheduleLoaded) {
      final currentState = state as ScheduleLoaded;
      final newCategory = event.category;

      final List<ScheduleModel> filtered = event.category == null
          ? currentState.allSchedules
          : currentState.allSchedules
                .where((schedule) => schedule.category == newCategory)
                .toList();

      emit(
        currentState.copyWith(
          filteredSchedules: filtered,
          currentCategory: event.category,
        ),
      );
    }
  }
}

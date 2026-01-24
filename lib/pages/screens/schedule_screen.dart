import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:therayu_user/blocs/schedule/schedule_bloc.dart';
import 'package:therayu_user/blocs/schedule/schedule_event.dart';
import 'package:therayu_user/blocs/schedule/schedule_state.dart';
import 'package:therayu_user/models/schedule_model.dart';
import 'package:therayu_user/pages/screens/schedule_screen_components/all_schedule_screen.dart';
import 'package:therayu_user/pages/screens/schedule_screen_components/doctor_schedule_screen.dart';
import 'package:therayu_user/pages/screens/schedule_screen_components/lab_and_scans_schedule_screen.dart';
import 'package:therayu_user/pages/screens/schedule_screen_components/yoga_schedule_screen.dart';
import 'package:therayu_user/utils/colors.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 4, vsync: this);

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;

      final bloc = context.read<ScheduleBloc>();

      switch (_tabController.index) {
        case 0:
          bloc.add(FilterScheduleByCategory(category: null));
          break;
        case 1:
          bloc.add(
            FilterScheduleByCategory(category: AppointmentCategory.yoga),
          );
          break;
        case 2:
          bloc.add(
            FilterScheduleByCategory(category: AppointmentCategory.labScan),
          );
          break;
        case 3:
          bloc.add(
            FilterScheduleByCategory(category: AppointmentCategory.doctor),
          );
          break;
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ScheduleBloc, ScheduleState>(
      builder: (context, state) {
        final bool isLoading = state is ScheduleLoading;
        final List<ScheduleModel>? schedules = state is ScheduleLoaded
            ? state.filteredSchedules
            : null;
        if (state is ScheduleError) {
          return Center(child: Text(state.message));
        }
        return DefaultTabController(
          length: 4,
          child: Scaffold(
            appBar: AppBar(
              title: const Text(
                "Schedule",
                style: TextStyle(
                  fontFamily: "PoppinsRegular",
                  color: Color(primaryColor),
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  letterSpacing: -0.32,
                ),
              ),
            ),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDateSection(),
                _buildTabBar(context),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      AllScheduleScreen(
                        schedules: schedules,
                        isLoading: isLoading,
                      ),
                      YogaScheduleScreen(
                        schedules: schedules,
                        isLoading: isLoading,
                      ),
                      LabAndScansScheduleScreen(
                        schedules: schedules,
                        isLoading: isLoading,
                      ),
                      DoctorScheduleScreen(
                        schedules: schedules,
                        isLoading: isLoading,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDateSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DateFormat('dd, MMMM yyyy').format(DateTime.now()),
            style: const TextStyle(
              fontFamily: "PoppinsRegular",
              color: Color(primaryColor),
              fontWeight: FontWeight.w500,
              fontSize: 24,
              letterSpacing: -0.32,
            ),
          ),
          const Text(
            "Today's Appointments",
            style: TextStyle(
              fontFamily: "PoppinsRegular",
              color: Color(0xFF5A5A5A),
              fontWeight: FontWeight.w400,
              fontSize: 16,
              letterSpacing: -0.32,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar(BuildContext context) {
    return SizedBox(
      height: kTextTabBarHeight,
      child: TabBar(
        controller: _tabController,
        tabs: const [
          Tab(text: "All"),
          Tab(text: "Yoga"),
          Tab(text: "Lab & Scans"),
          Tab(text: "Doctor"),
        ],
      ),
    );
  }
}

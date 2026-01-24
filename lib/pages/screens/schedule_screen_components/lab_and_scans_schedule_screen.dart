import 'package:flutter/material.dart';
import 'package:therayu_user/components/cards/schedule_card.dart';
import 'package:therayu_user/components/loading_state/loading_reviews_state.dart';
import 'package:therayu_user/models/schedule_model.dart';

class LabAndScansScheduleScreen extends StatelessWidget {
  final List<ScheduleModel>? schedules;
  final bool isLoading;
  const LabAndScansScheduleScreen({super.key, this.schedules, this.isLoading = true});

  @override
  Widget build(BuildContext context) {
    if(isLoading) {
      return LoadingReviewsState();
    }
    if (schedules == null) {
      return Center(child: Text("No data found!"));
    }
    return ListView.builder(
      itemCount: schedules!.length,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      itemBuilder: (context, index) {
        final schedule = schedules![index];
        return ScheduleCard(schedule: schedule,);
      },
    );
  }
}

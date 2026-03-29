import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/pill_reminder/pill_reminder_event.dart';
import 'package:therayu_user/blocs/pill_reminder/pill_reminder_state.dart';

class PillBloc extends Bloc<PillEvent, PillState> {
  PillBloc()
    : super(
        PillLoaded(
          pills: [
            {
              "title": "Aspirin 100mg",
              "subtitle": "1 tablet after breakfast",
              "time": "10:25 AM • Today, Dec 28",
              "status": "Missed",
            },
            {
              "title": "Vitamin D3",
              "subtitle": "1 tablet with dinner",
              "time": "10:30 PM • Today, Dec 28",
              "status": "Scheduled",
            },
            {
              "title": "Vitamin ABC",
              "subtitle": "1 tablet with breakfast",
              "time": "08:30 PM • Today, Dec 28",
              "status": "Taken",
            },
          ],
        ),
      ) {
    on<UpdatePillStatus>((event, emit) {
      if (state is PillLoaded) {
        final updated = List<Map<String, String>>.from(
          (state as PillLoaded).pills,
        );

        updated[event.index]["status"] = event.status;

        emit(PillLoaded(pills: updated));
      }
    });

    on<UpdatePillTime>((event, emit) {
      if (state is PillLoaded) {
        final updated = List<Map<String, String>>.from(
          (state as PillLoaded).pills,
        );

        updated[event.index]["time"] = event.newTime;

        emit(PillLoaded(pills: updated));
      }
    });
  }
}

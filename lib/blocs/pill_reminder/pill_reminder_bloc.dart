import 'package:flutter_bloc/flutter_bloc.dart';
import 'pill_reminder_event.dart';
import 'pill_reminder_state.dart';

class PillReminderBloc extends Bloc<PillReminderEvent, PillReminderState> {
  PillReminderBloc() : super(PillReminderInitial()) {
    List<Map<String, String>> pills = [
      {
        "title": "Aspirin 100mg",
        "subtitle": "1 tablet after breakfast",
        "time": "10:25 AM • Today",
        "status": "Missed",
      },
      {
        "title": "Vitamin D3",
        "subtitle": "1 tablet with dinner",
        "time": "10:30 PM • Today",
        "status": "Scheduled",
      },
      {
        "title": "Vitamin ABC",
        "subtitle": "1 tablet with breakfast",
        "time": "08:30 PM • Today",
        "status": "Taken",
      },
    ];

    on<UpdatePillStatus>((event, emit) {
      pills[event.index]["status"] = event.status;

      emit(PillReminderLoaded(List.from(pills)));
    });

    on<UpdatePillTime>((event, emit) {
      pills[event.index]["time"] = event.newTime;

      emit(PillReminderLoaded(List.from(pills)));
    });

    emit(PillReminderLoaded(pills));
  }
}

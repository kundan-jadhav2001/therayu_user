abstract class PillReminderState {}

class PillReminderInitial extends PillReminderState {}

class PillReminderLoading extends PillReminderState {}

class PillReminderLoaded extends PillReminderState {
  final List<Map<String, String>> pills;

  PillReminderLoaded(this.pills);
}

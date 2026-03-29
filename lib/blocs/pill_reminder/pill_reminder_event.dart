abstract class PillReminderEvent {}

class UpdatePillStatus extends PillReminderEvent {
  final int index;
  final String status;

  UpdatePillStatus(this.index, this.status);
}

class UpdatePillTime extends PillReminderEvent {
  final int index;
  final String newTime;

  UpdatePillTime(this.index, this.newTime);
}

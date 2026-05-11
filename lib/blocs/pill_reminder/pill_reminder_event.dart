abstract class PillEvent {}

class UpdatePillStatus extends PillEvent {
  final int index;
  final String status;

  UpdatePillStatus(this.index, this.status);
}

class UpdatePillTime extends PillEvent {
  final int index;
  final String newTime;

  UpdatePillTime(this.index, this.newTime);
}
